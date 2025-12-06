FROM gradle:8.14.2-jdk21 AS builder
WORKDIR /demo-app
COPY . .
RUN gradle clean bootJar --no-daemon

FROM eclipse-temurin:21-jre
WORKDIR /demo-app
COPY --from=builder /demo-app/build/libs/*.jar app.jar
ENTRYPOINT ["java","-jar","app.jar"]
