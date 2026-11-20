
# Stage 1: Build Spring Boot application
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests


# Stage 2: Runtime with Java and Nginx
FROM eclipse-temurin:21-jre

WORKDIR /app

# Install Nginx and envsubst
RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx gettext-base \
    && rm -rf /var/lib/apt/lists/*

# Copy Spring Boot JAR
COPY --from=build /app/target/backend-0.0.1-SNAPSHOT.jar /app/app.jar

# Copy Nginx configuration template
COPY nginx.conf.template /etc/nginx/templates/nginx.conf.template

# Copy startup script
COPY start.sh /app/start.sh

RUN chmod +x /app/start.sh

# Start Spring Boot and Nginx
ENTRYPOINT ["/bin/bash", "/app/start.sh"]
