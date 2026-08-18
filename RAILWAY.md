# Despliegue en Railway

1. Sube esta carpeta completa a un repositorio de GitHub. No subas claves ni archivos `.env`.
2. En Railway crea un proyecto con dos servicios: **MySQL** y el servicio de GitHub de esta aplicacion.
3. En el servicio web, en **Variables**, agrega referencias al servicio MySQL para:

   ```text
   MYSQLHOST
   MYSQLPORT
   MYSQLDATABASE
   MYSQLUSER
   MYSQLPASSWORD
   ```

   Alternativamente define `NEINS_DB_URL`, `NEINS_DB_USER` y `NEINS_DB_PASSWORD`.
   La URL debe tener la forma:

   ```text
   jdbc:mysql://HOST:PUERTO/BASE?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true
   ```

4. Importa `database/Neins_RAILWAY.sql` en la base MySQL. Este archivo ya excluye `DROP DATABASE`, `CREATE DATABASE` y `USE Neins`, por lo que usa la base creada por Railway.
5. Railway detectara el `Dockerfile`, iniciara GlassFish y atendera el puerto inyectado en `PORT`. La comprobacion de salud usa `/`.

## Verificacion

- Abre el dominio publico que Railway asigna al servicio.
- Crea una cuenta con el codigo mostrado por el formulario.
- Inicia sesion con la cuenta creada.

Si aparece `Communications link failure`, las variables MySQL no estan referenciadas correctamente o el servicio web intenta conectarse al host local. No uses `localhost` ni `127.0.0.1` para la base de datos en Railway.
