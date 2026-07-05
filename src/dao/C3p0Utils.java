package dao;

import com.mchange.v2.c3p0.ComboPooledDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import javax.sql.DataSource;

public class C3p0Utils {
    // 1. 创建连接池对象（它会自动读取 src 下的 c3p0.properties）
    private static DataSource ds = new ComboPooledDataSource();
    
    // 2. account 数据库连接池（对应 c3p0.properties 中 account.xxx 配置）
    private static DataSource accountDs = new ComboPooledDataSource("account");

    // 3. 获取 shop 数据库连接
    public static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }

    // 4. 获取 account 数据库连接（user_address 表在这里）
    public static Connection getAccountConnection() throws SQLException {
        return accountDs.getConnection();
    }

    // 5. 获取 shop 数据源
    public static DataSource getDataSource() {
        return ds;
    }
    
    // 6. 获取 account 数据源
    public static DataSource getAccountDataSource() {
        return accountDs;
    }
}
