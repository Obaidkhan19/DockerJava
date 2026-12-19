docker file => docker image => container



FROM openjdk:17-jdk-alpine

WORKDIR  /app   = create a folder  in container where app code is stored

COPY . .   = copy things from src in my project to my container

RUN   javac   Main.java = app main src folder ma main.java  ko run krna

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]

`CMD ["--server.port=8080"]`so 


- ENTRYPOINT = What to run.
- CMD = With what default options?



## **Mandatory vs optional**

| Instruction    | Mandatory? | Purpose                     |
| -------------- | ---------- | --------------------------- |
| `FROM`       | Yes        | Select Java image           |
| `WORKDIR`    | Optional   | Set working directory       |
| `COPY`       | Yes        | Copy application into image |
| `RUN`        | Optional   | Execute build commands      |
| `EXPOSE`     | Optional   | Document application port   |
| `ENTRYPOINT` | Yes        | Start application           |
| `CMD`        | Optional   | Default arguments           |
