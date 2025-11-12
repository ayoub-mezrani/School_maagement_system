package my_package;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class connextion {
    public static Connection getCon() {
        try {
            // Register the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Replace with your actual database credentials
            String url = "jdbc:mysql://localhost:3306/ecole_primaire";
            String user = "root";
            String password = ""; // Replace with your password

            // Establish the database connection
            Connection con = DriverManager.getConnection(url, user, password);
            return con;
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("Error connecting to database: " + e.getMessage());
            return null;
        }
    }
}