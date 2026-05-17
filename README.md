# rest-api

Spring Boot REST API with Auth0 OAuth2 login, Thymeleaf views, and Spring Security.

## Requirements

- Java 17+
- Auth0 application (Regular Web Application)

## Setup

1. Copy the example config and add your Auth0 credentials:

   ```bash
   cp src/main/resources/application.yaml.example src/main/resources/application.yaml
   ```

2. In [Auth0 Dashboard](https://manage.auth0.com/), set **Allowed Callback URLs** to:

   ```
   http://localhost:3000/login/oauth2/code/auth0
   ```

3. Set **Allowed Logout URLs** to:

   ```
   http://localhost:3000
   ```

## Run

```bash
./gradlew bootRun
```

Open http://localhost:3000

## Endpoints

| Path | Description |
|------|-------------|
| `/` | Home page (public) |
| `/profile` | User profile (authenticated) |
| `/data` | Sample API (authenticated) |

## Test

```bash
./gradlew test
```
