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
 * 数据库连接池工具类
 * 使用HikariCP实现高性能数据库连接池
 */
public class DatabaseUtil {
    
    private static final Logger logger = LoggerFactory.getLogger(DatabaseUtil.class);
    private static HikariDataSource dataSource;
    
    static {
        try {
            // 加载数据库配置文件
            Properties properties = loadProperties();
            
            // 创建HikariCP配置
            HikariConfig config = new HikariConfig();
            
            // 设置数据库连接参数
            config.setDriverClassName(properties.getProperty("db.driver", "com.mysql.cj.jdbc.Driver"));
            config.setJdbcUrl(properties.getProperty("db.url"));
            config.setUsername(properties.getProperty("db.username"));
            config.setPassword(properties.getProperty("db.password"));
            
            // 设置连接池参数
            config.setPoolName(properties.getProperty("db.pool.name", "StardewValleyPool"));
            config.setMinimumIdle(Integer.parseInt(properties.getProperty("db.pool.minIdle", "5")));
            config.setMaximumPoolSize(Integer.parseInt(properties.getProperty("db.pool.maxPoolSize", "20")));
            config.setConnectionTimeout(Long.parseLong(properties.getProperty("db.pool.connectionTimeout", "30000")));
            config.setIdleTimeout(Long.parseLong(properties.getProperty("db.pool.idleTimeout", "600000")));
            config.setMaxLifetime(Long.parseLong(properties.getProperty("db.pool.maxLifetime", "1800000")));
            config.setLeakDetectionThreshold(Long.parseLong(properties.getProperty("db.pool.leakDetectionThreshold", "60000")));
            
            // 设置连接测试参数
            config.setConnectionTestQuery("SELECT 1");
            config.setValidationTimeout(5000);
            
            // 创建数据源
            dataSource = new HikariDataSource(config);
            
            logger.info("数据库连接池初始化成功 - {}", config.getPoolName());
            
        } catch (Exception e) {
            logger.error("数据库连接池初始化失败", e);
            throw new RuntimeException("数据库连接池初始化失败", e);
        }
    }
    
    /**
     * 获取数据库连接
     * @return 数据库连接
     * @throws SQLException 当获取连接失败时抛出
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
    
    /**
     * 获取数据源
     * @return HikariDataSource实例
     */
    public static HikariDataSource getDataSource() {
        return dataSource;
    }
    
    /**
     * 关闭数据源
     */
    public static void closeDataSource() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
            logger.info("数据库连接池已关闭");
        }
    }
    
    /**
     * 测试数据库连接
     * @return 连接是否成功
     */
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            return conn != null && conn.isValid(5);
        } catch (SQLException e) {
            logger.error("数据库连接测试失败", e);
            return false;
        }
    }
    
    /**
     * 加载配置文件
     * @return Properties对象
     * @throws IOException 当加载配置文件失败时抛出
     */
    private static Properties loadProperties() throws IOException {
        Properties properties = new Properties();
        
        try (InputStream input = DatabaseUtil.class.getClassLoader().getResourceAsStream("database.properties")) {
            if (input == null) {
                throw new IOException("无法找到 database.properties 配置文件");
            }
            properties.load(input);
            logger.info("数据库配置文件加载成功");
        }
        
        return properties;
    }
    
    /**
     * 获取数据库连接信息（用于调试，不包含密码）
     * @return 连接信息字符串
     */
    public static String getConnectionInfo() {
        if (dataSource != null) {
            return "Pool: %s, Active: %d, Idle: %d, Total: %d".formatted(
                    dataSource.getPoolName(),
                    dataSource.getHikariPoolMXBean().getActiveConnections(),
                    dataSource.getHikariPoolMXBean().getIdleConnections(),
                    dataSource.getHikariPoolMXBean().getTotalConnections());
        }
        return "数据源未初始化";
    }
}