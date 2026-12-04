package com.petadoption.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DB {

    private static final String URL =
            System.getenv().getOrDefault(
                    "PET_DB_URL",
                    "jdbc:mysql://localhost:3306/pet_adoption?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
            );

    private static final String USER =
            System.getenv().getOrDefault(
                    "PET_DB_USER",
                    "root"
            );

    private static final String PASSWORD =
            System.getenv().getOrDefault(
                    "PET_DB_PASSWORD",
                    "CHANGE_ME"
            );

    private DB() {
        // Prevent object creation
    }

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "MySQL JDBC driver is missing from the application.",
                    e
            );
        }

        return DriverManager.getConnection(
                URL,
                USER,
                PASSWORD
        );
    }
}
