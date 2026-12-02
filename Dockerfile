# Use actively maintained official Java 17 JRE image
FROM eclipse-temurin:17-jre-jammy

# Set working dir
WORKDIR /app

# Copy Maven build output
COPY target/*.jar app.jar

# Expose port
EXPOSE 8080

# Run app with active profile
ENTRYPOINT ["java", "-jar", "app.jar"]
