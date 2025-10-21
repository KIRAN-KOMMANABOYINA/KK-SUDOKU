# Use official Eclipse Temurin JDK 17 image
FROM eclipse-temurin:17-jdk-jammy

# Set working directory
WORKDIR /app

# Copy Maven wrapper and pom.xml
COPY mvnw mvnw.cmd pom.xml ./
COPY .mvn .mvn

# Download dependencies (offline mode)
RUN ./mvnw dependency:go-offline -B

# Copy the source code
COPY src src

# Package the Spring Boot app
RUN ./mvnw package -DskipTests

# Expose port 8080
EXPOSE 8080

# Run the JAR
CMD ["java", "-jar", "target/kk-sudoku-0.0.1-SNAPSHOT.jar"]
