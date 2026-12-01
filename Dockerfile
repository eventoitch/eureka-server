# Etapa 1: compilar el JAR con el wrapper de Maven del proyecto (Java 21)
FROM docker.io/library/eclipse-temurin:21-jdk AS build
WORKDIR /build
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B -q dependency:go-offline
COPY src/ src/
RUN ./mvnw -B -q clean package

# Etapa 2: imagen liviana solo con el JRE y el JAR
FROM docker.io/library/eclipse-temurin:21-jre
WORKDIR /app
RUN useradd --system --uid 10001 appuser
COPY --from=build /build/target/eureka-server-0.0.1-SNAPSHOT.jar app.jar
USER appuser
EXPOSE 8761
# Ajustado para instancias de 512 MB: deja memoria fuera del heap
ENV JAVA_OPTS="-XX:MaxRAMPercentage=50 -XX:+UseSerialGC -Xss512k"
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar /app/app.jar"]
