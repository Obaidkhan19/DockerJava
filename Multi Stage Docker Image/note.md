used exiting dockerfile 

only docker file is changed not docker compose





Java – Multi-stage Docker (Simple Notes)
Docker image is big, so we use a multi-stage Docker build.

- Stage 1: Use a big JDK image to compile Java code and install dependencies.
- Stage 2: Use a smaller JRE image to run the application.
- Copy the generated JAR from the big image to the small image.

# Stage 1 – Big image (JDK)

FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

COPY . .

RUN mvn package -DskipTests

# Stage 2 – Small image (JRE)  java runtime env

FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=builder /app/target/*.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]

The JDK image and build files are stored in Docker's temporary **builder stage**, not in a folder on your Ubuntu system.

For example:
FROM maven:3.9-eclipse-temurin-21 AS builder
WORKDIR /app
COPY . .
RUN mvn package -DskipTests

- JDK is inside the builder stage.
- Your Java code is copied into /app.
- Maven creates the JAR inside /app/target/.
  Then:
  COPY --from=builder /app/target/*.jar app.jar

Copies the JAR into the final JRE image.

In short: Builder stage = temporary build environment managed by Docker.
