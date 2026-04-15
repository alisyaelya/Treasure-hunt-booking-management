package connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class connectionManager {
    private static Connection con;
    private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String DB_CONNECTION = "jdbc:mysql://localhost/treasurehunt";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";
    
    private static final Logger LOGGER = Logger.getLogger(connectionManager.class.getName());

    private connectionManager() {
        // private constructor to prevent instantiation
    }

    public static Connection getConnection() {
        if (con == null) {
            try {
                Class.forName(DB_DRIVER);
                con = DriverManager.getConnection(DB_CONNECTION, DB_USER, DB_PASSWORD);
                LOGGER.log(Level.INFO, "Database connected successfully.");
            } catch (ClassNotFoundException e) {
                LOGGER.log(Level.SEVERE, "Database Driver not found", e);
            } catch (SQLException e) {
                LOGGER.log(Level.SEVERE, "Failed to create the database connection", e);
            }
        }
        return con;
    }

    public static void closeConnection() {
        if (con != null) {
            try {
                con.close();
                LOGGER.log(Level.INFO, "Database connection closed.");
            } catch (SQLException e) {
                LOGGER.log(Level.SEVERE, "Failed to close the database connection", e);
            }
        }
    }
}
