# ---------- Stage 1: Build ----------
    FROM maven:3.9.9-eclipse-temurin-21 AS build

    WORKDIR /app
    
    # cache dependencies first
    COPY pom.xml .
    RUN mvn -B -q -e -DskipTests dependency:go-offline
    
    # copy source
    COPY src ./src
    
    # build jar
    RUN mvn -B -DskipTests clean package
    
    
    # ---------- Stage 2: Runtime ----------
    FROM eclipse-temurin:21-jre-alpine
    
    WORKDIR /app
    
    # create non-root user
    RUN addgroup -S spring && adduser -S spring -G spring
    
    # copy jar from build stage
    COPY --from=build /app/target/*.jar app.jar
    
    # permissions
    RUN chown -R spring:spring /app
    USER spring
    
    EXPOSE 8080
    
    # JVM optimizations for containers
    ENTRYPOINT ["java","-XX:+UseContainerSupport","-XX:MaxRAMPercentage=75.0","-jar","/app/app.jar"]