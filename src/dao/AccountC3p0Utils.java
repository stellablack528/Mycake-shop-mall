package dao;

import com.mchange.v2.c3p0.ComboPooledDataSource;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;

public class AccountC3p0Utils {
    private static DataSource ds;

    static {
        ComboPooledDataSource cpds = new ComboPooledDataSource();
        try {
            cpds.setDriverClass("com.mysql.cj.jdbc.Driver");
            cpds.setJdbcUrl("jdbc:mysql://localhost:3306/account?useSSL=false&serverTimezone=UTC");
            cpds.setUser("root");
            cpds.setPassword("123456");
            cpds.setInitialPoolSize(3);
            cpds.setMaxPoolSize(10);
            cpds.setMinPoolSize(2);
            ds = cpds;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }
}