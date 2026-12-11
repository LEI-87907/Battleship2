# Imagem Docker do servidor REST do jogo Battleship (Spring Boot).
# Antes do "docker build" é preciso gerar o jar com:  mvn clean package
#
#   docker build -t battleship-game:latest .
#   docker run --rm -p 8080:8080 battleship-game:latest

# Imagem base só com o Java 21 (JRE), em Alpine Linux para ficar pequena
FROM eclipse-temurin:21-jre-alpine

# Pasta de trabalho dentro do contentor
WORKDIR /app

# Copia o jar executável (fat jar criado pelo maven-shade-plugin)
COPY target/BattleshipGamePlayer-2.0.jar app.jar

# Porta em que o servidor REST fica à escuta (server.port no application.properties)
EXPOSE 8080

# Arranca o servidor
ENTRYPOINT ["java", "-jar", "app.jar"]
