
package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;
import io.github.cdimascio.dotenv.Dotenv;

public class DBConnect {

    private static Connection conn;

    public static Connection getConn() {
        try {
            Dotenv dotenv = Dotenv.load();

            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = dotenv.get("DB_URL");
            String username = dotenv.get("DB_USERNAME");
            String password = dotenv.get("DB_PASSWORD");

            conn = DriverManager.getConnection(url, username, password);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}
