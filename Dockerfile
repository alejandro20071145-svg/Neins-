FROM eclipse-temurin:17-jdk-jammy

ARG GLASSFISH_VERSION=7.0.16
ENV GLASSFISH_HOME=/opt/glassfish7/glassfish

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl unzip \
    && curl -fsSL "https://download.eclipse.org/ee4j/glassfish/glassfish-${GLASSFISH_VERSION}.zip" -o /tmp/glassfish.zip \
    && unzip -q /tmp/glassfish.zip -d /opt \
    && rm -rf /var/lib/apt/lists/* /tmp/glassfish.zip

COPY dist/Neins.war ${GLASSFISH_HOME}/domains/domain1/autodeploy/Neins.war
COPY railway-start.sh /usr/local/bin/railway-start

RUN chmod +x /usr/local/bin/railway-start

EXPOSE 8080
CMD ["/usr/local/bin/railway-start"]
