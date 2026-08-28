# syntax=docker/dockerfile:1
# Service: export-service
# Owner: team-fulfillment
FROM amazoncorretto:17.0.11-alpine3.19 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:17.0.11-alpine3.19
WORKDIR /opt/app
COPY --from=build /src/target/export-service.jar /opt/app/export-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/export-service.jar"]
