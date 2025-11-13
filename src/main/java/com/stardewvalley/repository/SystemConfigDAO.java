package com.stardewvalley.repository;

import com.stardewvalley.model.SystemConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.Objects;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 系统配置数据访问对象
 * 实现系统配置相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class SystemConfigDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(SystemConfigDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public SystemConfigDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO system_config (config_key, config_value, config_type, description, editable, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM system_config WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM system_config WHERE deleted = 0 ORDER BY config_key";
    private static final String SELECT_BY_KEY_SQL = "SELECT * FROM system_config WHERE config_key = ? AND deleted = 0";
    private static final String SELECT_BY_TYPE_SQL = "SELECT * FROM system_config WHERE config_type = ? AND deleted = 0 ORDER BY config_key";
    private static final String SELECT_EDITABLE_SQL = "SELECT * FROM system_config WHERE editable = 1 AND deleted = 0 ORDER BY config_key";
    private static final String SELECT_BY_KEYWORD_SQL = "SELECT * FROM system_config WHERE (config_key LIKE ? OR description LIKE ?) AND deleted = 0 ORDER BY config_key";
    private static final String UPDATE_SQL = "UPDATE system_config SET config_value = ?, description = ?, editable = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_VALUE_BY_KEY_SQL = "UPDATE system_config SET config_value = ?, updated_at = ? WHERE config_key = ? AND deleted = 0";
    private static final String DELETE_SQL = "UPDATE system_config SET deleted = 1 WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM system_config WHERE deleted = 0";
    private static final String COUNT_BY_TYPE_SQL = "SELECT COUNT(*) FROM system_config WHERE config_type = ? AND deleted = 0";
    private static final String DELETE_BY_KEY_SQL = "UPDATE system_config SET deleted = 1 WHERE config_key = ?";
    
    public Integer insert(SystemConfig systemConfig) {
        try {
            return jdbcTemplate.update(INSERT_SQL, systemConfig.getConfigKey(), systemConfig.getConfigValue(), systemConfig.getConfigType(), systemConfig.getDescription(), systemConfig.isEditable(), Timestamp.valueOf(systemConfig.getCreatedAt()), Timestamp.valueOf(systemConfig.getUpdatedAt()));
        } catch (Exception e) {
            logger.error("插入系统配置失败", e);
        }
        return null;
    }
    
    public SystemConfig findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询系统配置失败: " + id, e);
        }
        return null;
    }
    
    public List<SystemConfig> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs));
        } catch (Exception e) {
            logger.error("查询所有系统配置失败", e);
        }
        return new ArrayList<>();
    }
    
    public boolean update(SystemConfig systemConfig) {
        try {
            return jdbcTemplate.update(UPDATE_SQL, systemConfig.getConfigValue(), systemConfig.getDescription(), systemConfig.isEditable(), Timestamp.valueOf(systemConfig.getUpdatedAt()), systemConfig.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新系统配置失败: " + systemConfig.getId(), e);
        }
        return false;
    }
    
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, id) > 0;
        } catch (Exception e) {
            logger.error("删除系统配置失败: " + id, e);
        }
        return false;
    }
    
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计系统配置数量失败", e);
        }
        return 0;
    }
    
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public SystemConfig findByKey(String configKey) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_KEY_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs), configKey);
        } catch (Exception e) {
            logger.error("根据配置键查询系统配置失败: " + configKey, e);
        }
        return null;
    }
    
    public List<SystemConfig> findByType(String configType) {
        try {
            return jdbcTemplate.query(SELECT_BY_TYPE_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs), configType);
        } catch (Exception e) {
            logger.error("根据配置类型查询系统配置失败: " + configType, e);
        }
        return new ArrayList<>();
    }
    
    public List<SystemConfig> findEditable() {
        try {
            return jdbcTemplate.query(SELECT_EDITABLE_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs));
        } catch (Exception e) {
            logger.error("查询可编辑的系统配置失败", e);
        }
        return new ArrayList<>();
    }
    
    public List<SystemConfig> searchByKeyword(String keyword) {
        String searchPattern = "%" + keyword + "%";
        try {
            return jdbcTemplate.query(SELECT_BY_KEYWORD_SQL, (rs, rowNum) -> mapResultSetToSystemConfig(rs), searchPattern, searchPattern);
        } catch (Exception e) {
            logger.error("根据关键词搜索系统配置失败: " + keyword, e);
        }
        return new ArrayList<>();
    }
    
    public boolean updateValueByKey(String configKey, String configValue) {
        try {
            return jdbcTemplate.update(UPDATE_VALUE_BY_KEY_SQL, configValue, Timestamp.valueOf(LocalDateTime.now()), configKey) > 0;
        } catch (Exception e) {
            logger.error("根据配置键更新配置值失败: " + configKey, e);
        }
        return false;
    }
    
    public boolean deleteByKey(String configKey) {
        try {
            return jdbcTemplate.update(DELETE_BY_KEY_SQL, configKey) > 0;
        } catch (Exception e) {
            logger.error("根据配置键删除系统配置失败: " + configKey, e);
        }
        return false;
    }
    
    public long countByType(String configType) {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_BY_TYPE_SQL, Long.class, configType);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计指定类型的系统配置数量失败: " + configType, e);
        }
        return 0;
    }
    
    // 获取所有配置为Map形式，便于快速访问
    public Map<String, String> getAllConfigsAsMap() {
        Map<String, String> configMap = new HashMap<>();
        try {
            jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> {
                configMap.put(rs.getString("config_key"), rs.getString("config_value"));
                return null;
            });
        } catch (Exception e) {
            logger.error("获取所有配置为Map形式失败", e);
        }
        return configMap;
    }
    
    // 批量更新配置
    public boolean batchUpdateValues(Map<String, String> configMap) {
        try {
            if (configMap == null || configMap.isEmpty()) {
                return true;
            }
            List<Object[]> batchParams = new ArrayList<>(configMap.size());
            for (Map.Entry<String, String> entry : configMap.entrySet()) {
                batchParams.add(new Object[]{entry.getValue(), Timestamp.valueOf(LocalDateTime.now()), entry.getKey()});
            }
            jdbcTemplate.batchUpdate(UPDATE_VALUE_BY_KEY_SQL, batchParams);
            return true;
        } catch (Exception e) {
            logger.error("批量更新配置值失败", e);
            return false;
        }
    }
    
    // 辅助方法
    private SystemConfig mapResultSetToSystemConfig(ResultSet rs) throws SQLException {
        SystemConfig config = new SystemConfig();
        config.setId(rs.getInt("id"));
        config.setConfigKey(rs.getString("config_key"));
        config.setConfigValue(rs.getString("config_value"));
        config.setConfigType(rs.getString("config_type"));
        config.setDescription(rs.getString("description"));
        config.setEditable(rs.getBoolean("editable"));
        config.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        config.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        return config;
    }
}