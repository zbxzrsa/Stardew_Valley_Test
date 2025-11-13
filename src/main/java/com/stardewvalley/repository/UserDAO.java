package com.stardewvalley.repository;

import com.stardewvalley.model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.Objects;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 用户数据访问对象
 * 实现用户相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class UserDAO implements BaseDAO<User, Integer> {
    
    private static final Logger logger = LoggerFactory.getLogger(UserDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public UserDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO users (username, email, password, level, experience, coins, farm_name, created_at, updated_at, role) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM users WHERE id = ? AND deleted = 0";
    private static final String SELECT_BY_USERNAME_SQL = "SELECT * FROM users WHERE username = ? AND deleted = 0";
    private static final String SELECT_BY_EMAIL_SQL = "SELECT * FROM users WHERE email = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM users WHERE deleted = 0 ORDER BY created_at DESC";
    private static final String UPDATE_SQL = "UPDATE users SET username = ?, email = ?, password = ?, level = ?, experience = ?, coins = ?, farm_name = ?, updated_at = ?, role = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE users SET deleted = 1, updated_at = ? WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM users WHERE deleted = 0";
    private static final String UPDATE_LAST_LOGIN_SQL = "UPDATE users SET last_login = ? WHERE id = ?";
    private static final String UPDATE_COINS_SQL = "UPDATE users SET coins = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_EXPERIENCE_SQL = "UPDATE users SET experience = ?, level = ?, updated_at = ? WHERE id = ?";
    
    @Override
    public Integer insert(User user) {
        try {
            return jdbcTemplate.update(INSERT_SQL,
                    user.getUsername(), user.getEmail(), user.getPassword(),
                    user.getLevel(), user.getExperience(), user.getCoins(),
                    user.getFarmName(), Timestamp.valueOf(user.getCreatedAt()),
                    Timestamp.valueOf(user.getUpdatedAt()), user.getRole());
        } catch (Exception e) {
            logger.error("插入用户失败: " + user.getUsername(), e);
        }
        return null;
    }
    
    @Override
    public User findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToUser(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询用户失败: " + id, e);
        }
        return null;
    }
    
    @Override
    public List<User> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToUser(rs));
        } catch (Exception e) {
            logger.error("查询所有用户失败", e);
        }
        return new ArrayList<>();
    }
    
    @Override
    public boolean update(User user) {
        try {
            return jdbcTemplate.update(UPDATE_SQL,
                    user.getUsername(), user.getEmail(), user.getPassword(),
                    user.getLevel(), user.getExperience(), user.getCoins(),
                    user.getFarmName(), Timestamp.valueOf(user.getUpdatedAt()),
                    user.getRole(), user.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新用户失败: " + user.getId(), e);
        }
        return false;
    }
    
    @Override
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("删除用户失败: " + id, e);
        }
        return false;
    }
    
    @Override
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户数量失败", e);
        }
        return 0;
    }
    
    @Override
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public User findByUsername(String username) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_USERNAME_SQL, (rs, rowNum) -> mapResultSetToUser(rs), username);
        } catch (Exception e) {
            logger.error("根据用户名查询用户失败: " + username, e);
        }
        return null;
    }
    
    public User findByEmail(String email) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_EMAIL_SQL, (rs, rowNum) -> mapResultSetToUser(rs), email);
        } catch (Exception e) {
            logger.error("根据邮箱查询用户失败: " + email, e);
        }
        return null;
    }
    
    public boolean updateLastLogin(Integer userId) {
        try {
            return jdbcTemplate.update(UPDATE_LAST_LOGIN_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), userId) > 0;
        } catch (Exception e) {
            logger.error("更新用户最后登录时间失败: " + userId, e);
        }
        return false;
    }
    
    public boolean updateCoins(Integer userId, java.math.BigDecimal coins) {
        try {
            return jdbcTemplate.update(UPDATE_COINS_SQL, coins, Timestamp.valueOf(java.time.LocalDateTime.now()), userId) > 0;
        } catch (Exception e) {
            logger.error("更新用户金币失败: " + userId, e);
        }
        return false;
    }
    
    public boolean updateExperience(Integer userId, int experience, int level) {
        try {
            return jdbcTemplate.update(UPDATE_EXPERIENCE_SQL, experience, level, Timestamp.valueOf(java.time.LocalDateTime.now()), userId) > 0;
        } catch (Exception e) {
            logger.error("更新用户经验值失败: " + userId, e);
        }
        return false;
    }
    
    // 辅助方法
    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setLevel(rs.getInt("level"));
        user.setExperience(rs.getInt("experience"));
        user.setCoins(rs.getBigDecimal("coins"));
        user.setFarmName(rs.getString("farm_name"));
        user.setRole(rs.getString("role"));
        user.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        user.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        Timestamp lastLogin = rs.getTimestamp("last_login");
        if (lastLogin != null) {
            user.setLastLogin(lastLogin.toLocalDateTime());
        }
        
        return user;
    }
}