
# Use Java 21 as the base image
FROM eclipse-temurin:21-jre

# Set working directory
WORKDIR /app

# Copy Spring Boot JAR into Docker image
COPY target/spring-boot-app-0.0.1-SNAPSHOT.jar app.jar

# Expose application port
EXPOSE 8080

# Run Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
