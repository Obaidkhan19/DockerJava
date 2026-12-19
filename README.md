# Register API

Simple Java 21 + Spring Boot REST API for learning and later Docker practice.

## Requirements
- Java 21
- Maven

## Run locally
From this project directory:

```bash
mvn spring-boot:run
```

The API starts at http://localhost:8080.

## Endpoints

Register a user (POST):

```bash
curl -X POST http://localhost:8080/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Obaid","email":"obaid@example.com","password":"test123"}'
```

List users (GET):

```bash
curl http://localhost:8080/api/users
```

Note: This is only a learning example. Data is stored in memory and disappears when the app restarts. Passwords are stored as plain text; do not use this implementation with real user data.
