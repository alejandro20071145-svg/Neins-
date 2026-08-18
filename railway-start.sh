#!/bin/sh
set -eu

# Railway inyecta PORT. GlassFish se configura inicialmente en 8080.
PORT="${PORT:-8080}"
DOMAIN_XML="${GLASSFISH_HOME}/domains/domain1/config/domain.xml"

sed -i "s/port=\"8080\" name=\"http-listener-1\"/port=\"${PORT}\" name=\"http-listener-1\"/" "${DOMAIN_XML}"

exec "${GLASSFISH_HOME}/bin/asadmin" start-domain --verbose domain1
