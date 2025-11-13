package com.stardewvalley.repository;

import com.stardewvalley.model.Animal;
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
 * 动物数据访问对象
 * 实现动物相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class AnimalDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(AnimalDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public AnimalDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO animals (name, description, type, category, purchase_price, product_name, product_price, base_happiness, housing_type, feeding_requirements, happiness_factors, image_url, is_active, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM animals WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM animals WHERE deleted = 0 ORDER BY name";
    private static final String SELECT_ACTIVE_SQL = "SELECT * FROM animals WHERE is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SELECT_BY_CATEGORY_SQL = "SELECT * FROM animals WHERE category = ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SELECT_BY_TYPE_SQL = "SELECT * FROM animals WHERE type = ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SEARCH_BY_NAME_SQL = "SELECT * FROM animals WHERE name LIKE ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SELECT_BY_HOUSING_TYPE_SQL = "SELECT * FROM animals WHERE housing_type = ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String UPDATE_SQL = "UPDATE animals SET name = ?, description = ?, type = ?, category = ?, purchase_price = ?, product_name = ?, product_price = ?, base_happiness = ?, housing_type = ?, feeding_requirements = ?, happiness_factors = ?, image_url = ?, is_active = ?, updated_at = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE animals SET deleted = 1, updated_at = ? WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM animals WHERE deleted = 0";
    private static final String UPDATE_ACTIVE_STATUS_SQL = "UPDATE animals SET is_active = ?, updated_at = ? WHERE id = ?";
    
    public Integer insert(Animal animal) {
        try {
            return jdbcTemplate.update(INSERT_SQL, animal.getName(), animal.getDescription(), animal.getType(), animal.getCategory(), animal.getPurchasePrice(), animal.getProductName(), animal.getProductPrice(), animal.getBaseHappiness(), animal.getHousingType(), animal.getFeedingRequirements(), animal.getHappinessFactors(), animal.getImageUrl(), animal.getIsActive(), Timestamp.valueOf(animal.getCreatedAt()), Timestamp.valueOf(animal.getUpdatedAt()));
        } catch (Exception e) {
            logger.error("插入动物失败: " + animal.getName(), e);
        }
        return null;
    }
    
    public Animal findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询动物失败: " + id, e);
        }
        return null;
    }
    
    public List<Animal> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs));
        } catch (Exception e) {
            logger.error("查询所有动物失败", e);
        }
        return new ArrayList<>();
    }
    
    public boolean update(Animal animal) {
        try {
            return jdbcTemplate.update(UPDATE_SQL, animal.getName(), animal.getDescription(), animal.getType(), animal.getCategory(), animal.getPurchasePrice(), animal.getProductName(), animal.getProductPrice(), animal.getBaseHappiness(), animal.getHousingType(), animal.getFeedingRequirements(), animal.getHappinessFactors(), animal.getImageUrl(), animal.getIsActive(), Timestamp.valueOf(animal.getUpdatedAt()), animal.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新动物失败: " + animal.getId(), e);
        }
        return false;
    }
    
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("删除动物失败: " + id, e);
        }
        return false;
    }
    
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计动物数量失败", e);
        }
        return 0;
    }
    
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public List<Animal> findActiveAnimals() {
        try {
            return jdbcTemplate.query(SELECT_ACTIVE_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs));
        } catch (Exception e) {
            logger.error("查询激活动物失败", e);
        }
        return new ArrayList<>();
    }
    
    public List<Animal> findByCategory(String category) {
        try {
            return jdbcTemplate.query(SELECT_BY_CATEGORY_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs), category);
        } catch (Exception e) {
            logger.error("根据类别查询动物失败: " + category, e);
        }
        return new ArrayList<>();
    }
    
    public List<Animal> findByType(String type) {
        try {
            return jdbcTemplate.query(SELECT_BY_TYPE_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs), type);
        } catch (Exception e) {
            logger.error("根据类型查询动物失败: " + type, e);
        }
        return new ArrayList<>();
    }
    
    public List<Animal> searchByName(String keyword) {
        try {
            return jdbcTemplate.query(SEARCH_BY_NAME_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs), "%" + keyword + "%");
        } catch (Exception e) {
            logger.error("根据名称搜索动物失败: " + keyword, e);
        }
        return new ArrayList<>();
    }
    
    public List<Animal> findByHousingType(String housingType) {
        try {
            return jdbcTemplate.query(SELECT_BY_HOUSING_TYPE_SQL, (rs, rowNum) -> mapResultSetToAnimal(rs), housingType);
        } catch (Exception e) {
            logger.error("根据住房类型查询动物失败: " + housingType, e);
        }
        return new ArrayList<>();
    }
    
    public boolean updateActiveStatus(Integer id, boolean isActive) {
        try {
            return jdbcTemplate.update(UPDATE_ACTIVE_STATUS_SQL, isActive, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新动物激活状态失败: " + id, e);
        }
        return false;
    }
    
    // 辅助方法
    private Animal mapResultSetToAnimal(ResultSet rs) throws SQLException {
        Animal animal = new Animal();
        animal.setId(rs.getInt("id"));
        animal.setName(rs.getString("name"));
        animal.setDescription(rs.getString("description"));
        animal.setType(rs.getString("type"));
        animal.setCategory(rs.getString("category"));
        animal.setPurchasePrice(rs.getBigDecimal("purchase_price"));
        animal.setProductName(rs.getString("product_name"));
        animal.setProductPrice(rs.getBigDecimal("product_price"));
        animal.setBaseHappiness(rs.getInt("base_happiness"));
        animal.setHousingType(rs.getString("housing_type"));
        animal.setFeedingRequirements(rs.getString("feeding_requirements"));
        animal.setHappinessFactors(rs.getString("happiness_factors"));
        animal.setImageUrl(rs.getString("image_url"));
        animal.setIsActive(rs.getBoolean("is_active"));
        animal.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        animal.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        return animal;
    }
}