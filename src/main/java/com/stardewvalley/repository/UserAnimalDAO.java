package com.stardewvalley.repository;

import com.stardewvalley.model.UserAnimal;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.Objects;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 用户动物数据访问对象
 * 实现用户动物关系相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class UserAnimalDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(UserAnimalDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public UserAnimalDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO user_animals (user_id, animal_id, animal_name, happiness, health, adopt_date, last_feed_date, last_pet_date, is_producing, production_count, status, notes, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM user_animals WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM user_animals WHERE deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_ID_SQL = "SELECT * FROM user_animals WHERE user_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_AND_STATUS_SQL = "SELECT * FROM user_animals WHERE user_id = ? AND status = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_AND_ANIMAL_ID_SQL = "SELECT * FROM user_animals WHERE user_id = ? AND animal_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_ANIMAL_ID_SQL = "SELECT * FROM user_animals WHERE animal_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_NEED_ATTENTION_SQL = "SELECT * FROM user_animals WHERE user_id = ? AND (happiness < 50 OR health < 80) AND status = 'active' AND deleted = 0 ORDER BY happiness, health";
    private static final String SELECT_PRODUCING_SQL = "SELECT * FROM user_animals WHERE user_id = ? AND is_producing = 1 AND status = 'active' AND deleted = 0 ORDER BY created_at DESC";
    private static final String UPDATE_SQL = "UPDATE user_animals SET animal_name = ?, happiness = ?, health = ?, last_feed_date = ?, last_pet_date = ?, is_producing = ?, production_count = ?, status = ?, notes = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_HAPPINESS_SQL = "UPDATE user_animals SET happiness = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_HEALTH_SQL = "UPDATE user_animals SET health = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_STATUS_SQL = "UPDATE user_animals SET status = ?, updated_at = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE user_animals SET deleted = 1, updated_at = ? WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM user_animals WHERE deleted = 0";
    private static final String COUNT_BY_USER_SQL = "SELECT COUNT(*) FROM user_animals WHERE user_id = ? AND deleted = 0";
    
    public Integer insert(UserAnimal userAnimal) {
        try {
            return jdbcTemplate.update(INSERT_SQL, userAnimal.getUserId(), userAnimal.getAnimalId(), userAnimal.getAnimalName(), userAnimal.getHappiness(), userAnimal.getHealth(), Date.valueOf(userAnimal.getAdoptDate()), userAnimal.getLastFeedDate() != null ? Date.valueOf(userAnimal.getLastFeedDate()) : null, userAnimal.getLastPetDate() != null ? Date.valueOf(userAnimal.getLastPetDate()) : null, userAnimal.getIsProducing(), userAnimal.getProductionCount(), userAnimal.getStatus(), userAnimal.getNotes(), Timestamp.valueOf(userAnimal.getCreatedAt()), Timestamp.valueOf(userAnimal.getUpdatedAt()));
        } catch (Exception e) {
            logger.error("插入用户动物失败", e);
        }
        return null;
    }
    
    public UserAnimal findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询用户动物失败: " + id, e);
        }
        return null;
    }
    
    public List<UserAnimal> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs));
        } catch (Exception e) {
            logger.error("查询所有用户动物失败", e);
        }
        return new ArrayList<>();
    }
    
    public boolean update(UserAnimal userAnimal) {
        try {
            return jdbcTemplate.update(UPDATE_SQL, userAnimal.getAnimalName(), userAnimal.getHappiness(), userAnimal.getHealth(), userAnimal.getLastFeedDate() != null ? Date.valueOf(userAnimal.getLastFeedDate()) : null, userAnimal.getLastPetDate() != null ? Date.valueOf(userAnimal.getLastPetDate()) : null, userAnimal.getIsProducing(), userAnimal.getProductionCount(), userAnimal.getStatus(), userAnimal.getNotes(), Timestamp.valueOf(userAnimal.getUpdatedAt()), userAnimal.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新用户动物失败: " + userAnimal.getId(), e);
        }
        return false;
    }
    
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("删除用户动物失败: " + id, e);
        }
        return false;
    }
    
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户动物数量失败", e);
        }
        return 0;
    }
    
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public List<UserAnimal> findByUserId(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_ID_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), userId);
        } catch (Exception e) {
            logger.error("根据用户ID查询用户动物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserAnimal> findByUserIdAndStatus(Integer userId, String status) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_AND_STATUS_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), userId, status);
        } catch (Exception e) {
            logger.error("根据用户ID和状态查询用户动物失败: " + userId + ", " + status, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserAnimal> findByAnimalId(Integer animalId) {
        try {
            return jdbcTemplate.query(SELECT_BY_ANIMAL_ID_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), animalId);
        } catch (Exception e) {
            logger.error("根据动物ID查询用户动物失败: " + animalId, e);
        }
        return new ArrayList<>();
    }

    public List<UserAnimal> findByUserIdAndAnimalId(Integer userId, Integer animalId) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_AND_ANIMAL_ID_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), userId, animalId);
        } catch (Exception e) {
            logger.error("根据用户ID和动物ID查询用户动物失败: " + userId + ", " + animalId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserAnimal> findNeedAttention(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_NEED_ATTENTION_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), userId);
        } catch (Exception e) {
            logger.error("查询需要关注的用户动物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserAnimal> findProducingAnimals(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_PRODUCING_SQL, (rs, rowNum) -> mapResultSetToUserAnimal(rs), userId);
        } catch (Exception e) {
            logger.error("查询生产中的用户动物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public boolean updateHappiness(Integer id, int happiness) {
        try {
            return jdbcTemplate.update(UPDATE_HAPPINESS_SQL, happiness, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新用户动物快乐度失败: " + id, e);
        }
        return false;
    }
    
    public boolean updateHealth(Integer id, int health) {
        try {
            return jdbcTemplate.update(UPDATE_HEALTH_SQL, health, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新用户动物健康度失败: " + id, e);
        }
        return false;
    }
    
    public boolean updateStatus(Integer id, String status) {
        try {
            return jdbcTemplate.update(UPDATE_STATUS_SQL, status, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新用户动物状态失败: " + id + ", " + status, e);
        }
        return false;
    }
    
    public long countByUserId(Integer userId) {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_BY_USER_SQL, Long.class, userId);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户动物数量失败: " + userId, e);
        }
        return 0;
    }
    
    // 辅助方法
    private UserAnimal mapResultSetToUserAnimal(ResultSet rs) throws SQLException {
        UserAnimal userAnimal = new UserAnimal();
        userAnimal.setId(rs.getInt("id"));
        userAnimal.setUserId(rs.getInt("user_id"));
        userAnimal.setAnimalId(rs.getInt("animal_id"));
        userAnimal.setAnimalName(rs.getString("animal_name"));
        userAnimal.setHappiness(rs.getInt("happiness"));
        userAnimal.setHealth(rs.getInt("health"));
        userAnimal.setAdoptDate(rs.getDate("adopt_date").toLocalDate());
        
        Date lastFeedDate = rs.getDate("last_feed_date");
        if (lastFeedDate != null) {
            userAnimal.setLastFeedDate(lastFeedDate.toLocalDate());
        }
        
        Date lastPetDate = rs.getDate("last_pet_date");
        if (lastPetDate != null) {
            userAnimal.setLastPetDate(lastPetDate.toLocalDate());
        }
        
        userAnimal.setIsProducing(rs.getBoolean("is_producing"));
        userAnimal.setProductionCount(rs.getInt("production_count"));
        userAnimal.setStatus(rs.getString("status"));
        userAnimal.setNotes(rs.getString("notes"));
        userAnimal.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        userAnimal.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        return userAnimal;
    }
}