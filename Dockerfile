# Use official Eclipse Temurin JDK 17 image
FROM eclipse-temurin:17-jdk-jammy AS builder

# Set working directory
WORKDIR /app

# Copy Maven wrapper and pom.xml
COPY mvnw mvnw.cmd pom.xml ./
COPY .mvn .mvn

# Give execute permission to Maven wrapper
RUN chmod +x mvnw

# Download dependencies (offline build prep)
RUN ./mvnw dependency:go-offline -B

# Copy the source code
COPY src src

# Package the Spring Boot app
RUN ./mvnw package -DskipTests

# Use a smaller runtime image
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar

# Expose port 8080
EXPOSE 8080

# Run the JAR
ENTRYPOINT ["java", "-jar", "app.jar"]
