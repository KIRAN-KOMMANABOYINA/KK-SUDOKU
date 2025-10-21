# ===============================
# 1️⃣ Build Stage
# ===============================
FROM eclipse-temurin:17-jdk-jammy AS builder

# Set working directory inside container
WORKDIR /app

# Copy Maven files first (for caching)
COPY mvnw mvnw.cmd pom.xml ./
COPY .mvn .mvn

# Download dependencies (offline build prep)
RUN ./mvnw dependency:go-offline -B

# Copy the source code
COPY src src

# Package the Spring Boot app (skip tests for speed)
RUN ./mvnw clean package -DskipTests

# ===============================
# 2️⃣ Runtime Stage
# ===============================
FROM eclipse-temurin:17-jre-jammy

# Set working directory for runtime
WORKDIR /app

# Copy the packaged JAR from the builder stage
COPY --from=builder /app/target/sudoku-0.0.1-SNAPSHOT.jar app.jar

# Expose the port used by Spring Boot
EXPOSE 8080

# Run the Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
