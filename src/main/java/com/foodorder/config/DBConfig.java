package com.foodorder.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConfig {
    
    private static String DB_URL;
    private static String DB_USER;
    private static String DB_PASSWORD;
    private static boolean initialized = false;

    static {
        initialize();
    }

    private static void initialize() {
        // Try to get from environment variables (Render/Railway)
        String databaseUrl = System.getenv("DATABASE_URL");
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");
        
        // Fallback to local development values
        if (databaseUrl == null || databaseUrl.isEmpty()) {
            // Local PostgreSQL (development)
            DB_URL = "jdbc:postgresql://localhost:5432/food_ordering";
            DB_USER = "postgres";
            DB_PASSWORD = "postgres";
        } else {
            // Parse DATABASE_URL (format: postgresql://user:pass@host:port/database)
            DB_URL = databaseUrl;
            
            // Extract user and password from DATABASE_URL
            // Format: postgresql://username:password@host:port/database
            String cleanUrl = databaseUrl.replace("jdbc:postgresql://", "");
            int atIndex = cleanUrl.indexOf('@');
            if (atIndex > 0) {
                String userPass = cleanUrl.substring(0, atIndex);
                int colonIndex = userPass.indexOf(':');
                if (colonIndex > 0) {
                    DB_USER = userPass.substring(0, colonIndex);
                    DB_PASSWORD = userPass.substring(colonIndex + 1);
                }
                
                // Extract host:port/database
                String hostPart = cleanUrl.substring(atIndex + 1);
                DB_URL = "jdbc:postgresql://" + hostPart;
            }
            
            if (user != null && !user.isEmpty()) {
                DB_USER = user;
            }
            if (password != null && !password.isEmpty()) {
                DB_PASSWORD = password;
            }
        }
        
        try {
            Class.forName("org.postgresql.Driver");
            initialized = true;
            System.out.println("✅ PostgreSQL driver loaded successfully");
            System.out.println("📊 Database: " + DB_URL);
        } catch (ClassNotFoundException e) {
            System.err.println("❌ PostgreSQL driver not found: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        if (!initialized) {
            initialize();
        }
        
        // Try with properties for better SSL support
        Properties props = new Properties();
        props.setProperty("user", DB_USER);
        props.setProperty("password", DB_PASSWORD);
        props.setProperty("ssl", "false");
        props.setProperty("sslmode", "disable");
        
        return DriverManager.getConnection(DB_URL, props);
    }

    // For backward compatibility
    public static Connection getConnection(String url, String user, String pass) throws SQLException {
        Properties props = new Properties();
        props.setProperty("user", user);
        props.setProperty("password", pass);
        props.setProperty("ssl", "false");
        props.setProperty("sslmode", "disable");
        
        return DriverManager.getConnection(url, props);
    }
    
    // Getters for debugging
    public static String getDbUrl() {
        return DB_URL;
    }
    
    public static String getDbUser() {
        return DB_USER;
    }
    
    public static boolean isInitialized() {
        return initialized;
    }
}