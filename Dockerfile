
# without multistage build      api is 557mb and db is 666mb (only multi for api for db use small image here db image is imported)
#FROM eclipse-temurin:21-jre

#WORKDIR /app

#COPY target/register-api-1.0.0.jar app.jar

#EXPOSE 8080

#ENTRYPOINT ["java", "-jar", "app.jar"]



#  with multistage build     now api is 395mb   

# Stage 1: Builder (JDK + Maven)

# Stage 1: Builder (JDK + Maven)
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

COPY . .

RUN mvn clean package -DskipTests


# Stage 2: Runtime (Lightweight Alpine JRE)
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]

