# Stage 1: Compilar el proyecto y generar el .jar con Gradle
FROM gradle:8.11-jdk21 AS build
WORKDIR /app

COPY gradlew .
COPY gradle gradle
COPY build.gradle settings.gradle ./
RUN chmod +x gradlew
RUN ./gradlew dependencies --no-daemon || true

COPY src src
RUN ./gradlew bootJar -x test --no-daemon

# Stage 2: Ejecutar la aplicacion con OpenJDK 
FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=build /app/build/libs/discografia-1.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]