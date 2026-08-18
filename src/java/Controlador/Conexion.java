package Controlador;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3307/Neins?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "";

    public Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                    databaseUrl(),
                    config("NEINS_DB_USER", config("MYSQLUSER", DEFAULT_USER)),
                    config("NEINS_DB_PASSWORD", config("MYSQLPASSWORD", DEFAULT_PASSWORD))
            );
        } catch (Exception e) {
            System.err.println("[NEINS] Error de conexión a MySQL: " + e.getMessage());
            throw new RuntimeException("No se pudo conectar a la base de datos: " + e.getMessage(), e);
        }
    }

    /**
     * Uses NEINS_DB_URL when it is configured.  On Railway, a linked MySQL
     * service exposes MYSQLHOST, MYSQLPORT and MYSQLDATABASE automatically.
     */
    private String databaseUrl() {
        String explicitUrl = config("NEINS_DB_URL", "");
        if (!explicitUrl.isEmpty()) {
            return explicitUrl;
        }

        String host = config("MYSQLHOST", "");
        if (!host.isEmpty()) {
            String port = config("MYSQLPORT", "3306");
            String database = config("MYSQLDATABASE", "Neins");
            return "jdbc:mysql://" + host + ":" + port + "/" + database
                    + "?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";
        }
        return DEFAULT_URL;
    }

    private String config(String key, String defaultValue) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(key);
        }
        return value == null || value.trim().isEmpty() ? defaultValue : value.trim();
    }
}
