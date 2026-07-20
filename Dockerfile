# --- Build Stage ---
FROM maven:3.9.12-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
# Build the application jar file skipping unit tests for speed
RUN mvn clean package -DskipTests

# --- Run Stage ---
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

# Expose the port (Render handles mapping this automatically)
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]