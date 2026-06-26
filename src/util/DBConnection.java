package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/yugveda_db";
    private static final String USERNAME = "root";
    private static final String PASSWORD = System.getenv().getOrDefault("YUGVEDA_DB_PASSWORD", "");

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. Add mysql-connector-j.jar in lib folder.", e);
        }
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}
