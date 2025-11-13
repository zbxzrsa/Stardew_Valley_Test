package com.stardewvalley.util;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

/**
 * 数据库连接工具类
 * 使用HikariCP连接池管理数据库连接
 */
public class DatabaseConnection {
    
    private static final Logger logger = LoggerFactory.getLogger(DatabaseConnection.class);
    private static final HikariDataSource dataSource;

    // 私有构造函数，防止实例化
    private DatabaseConnection() {}

    static {
        try {
            Properties props = new Properties();
            InputStream input = DatabaseConnection.class.getClassLoader().getResourceAsStream("database.properties");
            if (input == null) {
                throw new RuntimeException("Sorry, unable to find database.properties");
            }
            props.load(input);

            HikariConfig config = new HikariConfig(props);
            dataSource = new HikariDataSource(config);

            logger.info("Database connection pool initialized successfully.");

        } catch (IOException ex) {
            throw new RuntimeException("Failed to load database properties", ex);
        }
    }

    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    public static boolean testConnection() {
        try (Connection connection = getConnection()) {
            boolean valid = connection != null && connection.isValid(5);
            if (valid) {
                logger.info("数据库连接测试成功");
            } else {
                logger.error("数据库连接测试失败");
            }
            return valid;
        } catch (SQLException e) {
            logger.error("数据库连接测试失败", e);
            return false;
        }
    }

    public static void closeDataSource() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
            logger.info("Database connection pool has been closed.");
        }
    }
}