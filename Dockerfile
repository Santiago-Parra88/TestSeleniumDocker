# Usar imagen base con Java 11 y Maven
FROM maven:3.6.3-jdk-11

# Información del mantenedor
LABEL maintainer="cofeps"

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración de Maven
COPY pom.xml .

# Descargar dependencias (esto se cachea)
RUN mvn dependency:go-offline -B

# Copiar el código fuente
COPY src ./src

# Compilar la aplicación
RUN mvn compile -B

# Crear script de inicio que se conecta al ChromeDriver local
RUN echo '#!/bin/bash\n\
echo "Conectando a ChromeDriver en host.docker.internal:9515..."\n\
echo "Si falla, asegúrate de que ChromeDriver esté ejecutándose con: ./start-chromedriver-local.sh"\n\
mvn exec:java -Dexec.mainClass="ec.fin.jardinazuayo.HistorialFinancieroTest"\n\
' > /app/start.sh && chmod +x /app/start.sh

# Comando por defecto
CMD ["/app/start.sh"]
