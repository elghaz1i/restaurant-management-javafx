package com.restaurant.gestion_restaurant.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    private static final String URL = getSetting(
        "RESTAURANT_DB_URL",
        "jdbc:mysql://localhost:3306/restaurant_db?useSSL=false&serverTimezone=UTC"
    );
    private static final String USER = getSetting("RESTAURANT_DB_USER", "root");
    private static final String PASSWORD = getSetting("RESTAURANT_DB_PASSWORD", "");

    private static Connection connection = null;

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        }
        return connection;
    }

    private static String getSetting(String name, String defaultValue) {
        String value = System.getenv(name);
        return value == null || value.isBlank() ? defaultValue : value;
    }
}
