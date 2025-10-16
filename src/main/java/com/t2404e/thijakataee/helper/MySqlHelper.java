package com.t2404e.thijakataee.helper;

import javax.servlet.ServletContext;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class MySqlHelper {

    private static final String DEF_HOST = "127.0.0.1";
    private static final int    DEF_PORT = 3306;
    private static final String DEF_DB   = "player_evaluation";
    private static final String DEF_USER = "root";
    private static final String DEF_PASS = "";

    private static final String PARAMS =
            "useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC"
                    + "&tcpKeepAlive=true"
                    + "&allowPublicKeyRetrieval=true"
                    + "&useSSL=false";

    private final String jdbcUrl;
    private final String user;
    private final String pass;  

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // đảm bảo driver load trên Tomcat
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL Driver not found", e);
        }
    }

    public MySqlHelper(String jdbcUrl, String user, String pass) {
        this.jdbcUrl = jdbcUrl;
        this.user = user;
        this.pass = pass;
    }

    public static MySqlHelper fromContext(ServletContext ctx) {
        String url  = trimOrNull(ctx.getInitParameter("DB_URL"));
        String user = trimOrNull(ctx.getInitParameter("DB_USER"));
        String pass = trimOrNull(ctx.getInitParameter("DB_PASS"));

        if (url == null || url.isEmpty()) {
            // build url mặc định nếu bạn chưa cấu hình DB_URL
            url = "jdbc:mysql://" + DEF_HOST + ":" + DEF_PORT + "/" + DEF_DB + "?" + PARAMS;
        }
        if (user == null) user = DEF_USER;
        if (pass == null) pass = DEF_PASS;

        return new MySqlHelper(url, user, pass);
    }

    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(jdbcUrl, user, pass);
    }


    private static String trimOrNull(String s) {
        return s == null ? null : s.trim();
    }
}
