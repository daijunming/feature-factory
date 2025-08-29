# Stage 1: Build the application using Maven
FROM maven:3.8.5-openjdk-17 AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy the Maven project file
COPY pom.xml .

# Download dependencies to leverage Docker cache
RUN mvn dependency:go-offline

# Copy the rest of the application's source code
COPY src ./src

# Package the application, skipping tests as they will be run separately
RUN mvn package -DskipTests


# Stage 2: Create the final, lightweight image
FROM openjdk:17-jre-slim

# Set the working directory
WORKDIR /app

# Copy the executable JAR from the builder stage
COPY --from=builder /app/target/*.jar app.jar

# Expose the port the application will run on
EXPOSE 8080

# The command to run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
