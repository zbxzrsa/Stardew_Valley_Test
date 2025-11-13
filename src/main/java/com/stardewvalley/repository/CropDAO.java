package com.stardewvalley.repository;

import com.stardewvalley.model.Crop;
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
 * 农作物数据访问对象
 * 实现农作物相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class CropDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(CropDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public CropDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO crops (name, description, seed_price, sell_price, growth_days, season, type, quality, regrowth_days, fertilizer_effect, image_url, is_active, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM crops WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM crops WHERE deleted = 0 ORDER BY name";
    private static final String SELECT_ACTIVE_SQL = "SELECT * FROM crops WHERE is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SELECT_BY_SEASON_SQL = "SELECT * FROM crops WHERE season = ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SELECT_BY_TYPE_SQL = "SELECT * FROM crops WHERE type = ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String SEARCH_BY_NAME_SQL = "SELECT * FROM crops WHERE name LIKE ? AND is_active = 1 AND deleted = 0 ORDER BY name";
    private static final String UPDATE_SQL = "UPDATE crops SET name = ?, description = ?, seed_price = ?, sell_price = ?, growth_days = ?, season = ?, type = ?, quality = ?, regrowth_days = ?, fertilizer_effect = ?, image_url = ?, is_active = ?, updated_at = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE crops SET deleted = 1, updated_at = ? WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM crops WHERE deleted = 0";
    private static final String UPDATE_ACTIVE_STATUS_SQL = "UPDATE crops SET is_active = ?, updated_at = ? WHERE id = ?";
    
    public Integer insert(Crop crop) {
        try {
            return jdbcTemplate.update(INSERT_SQL, crop.getName(), crop.getDescription(), crop.getSeedPrice(), crop.getSellPrice(), crop.getGrowthDays(), crop.getSeason(), crop.getType(), crop.getQuality(), crop.getRegrowthDays(), crop.getFertilizerEffect(), crop.getImageUrl(), crop.getIsActive(), Timestamp.valueOf(crop.getCreatedAt()), Timestamp.valueOf(crop.getUpdatedAt()));
        } catch (Exception e) {
            logger.error("插入农作物失败: " + crop.getName(), e);
        }
        return null;
    }
    
    public Crop findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToCrop(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询农作物失败: " + id, e);
        }
        return null;
    }
    
    public List<Crop> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToCrop(rs));
        } catch (Exception e) {
            logger.error("查询所有农作物失败", e);
        }
        return new ArrayList<>();
    }
    
    public boolean update(Crop crop) {
        try {
            return jdbcTemplate.update(UPDATE_SQL, crop.getName(), crop.getDescription(), crop.getSeedPrice(), crop.getSellPrice(), crop.getGrowthDays(), crop.getSeason(), crop.getType(), crop.getQuality(), crop.getRegrowthDays(), crop.getFertilizerEffect(), crop.getImageUrl(), crop.getIsActive(), Timestamp.valueOf(crop.getUpdatedAt()), crop.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新农作物失败: " + crop.getId(), e);
        }
        return false;
    }
    
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("删除农作物失败: " + id, e);
        }
        return false;
    }
    
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计农作物数量失败", e);
        }
        return 0;
    }
    
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public List<Crop> findActiveCrops() {
        try {
            return jdbcTemplate.query(SELECT_ACTIVE_SQL, (rs, rowNum) -> mapResultSetToCrop(rs));
        } catch (Exception e) {
            logger.error("查询激活农作物失败", e);
        }
        return new ArrayList<>();
    }
    
    public List<Crop> findBySeason(String season) {
        try {
            return jdbcTemplate.query(SELECT_BY_SEASON_SQL, (rs, rowNum) -> mapResultSetToCrop(rs), season);
        } catch (Exception e) {
            logger.error("根据季节查询农作物失败: " + season, e);
        }
        return new ArrayList<>();
    }
    
    public List<Crop> findByType(String type) {
        try {
            return jdbcTemplate.query(SELECT_BY_TYPE_SQL, (rs, rowNum) -> mapResultSetToCrop(rs), type);
        } catch (Exception e) {
            logger.error("根据类型查询农作物失败: " + type, e);
        }
        return new ArrayList<>();
    }
    
    public List<Crop> searchByName(String keyword) {
        try {
            return jdbcTemplate.query(SEARCH_BY_NAME_SQL, (rs, rowNum) -> mapResultSetToCrop(rs), "%" + keyword + "%");
        } catch (Exception e) {
            logger.error("根据名称搜索农作物失败: " + keyword, e);
        }
        return new ArrayList<>();
    }
    
    public boolean updateActiveStatus(Integer id, boolean isActive) {
        try {
            return jdbcTemplate.update(UPDATE_ACTIVE_STATUS_SQL, isActive, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新农作物激活状态失败: " + id, e);
        }
        return false;
    }
    
    // 辅助方法
    private Crop mapResultSetToCrop(ResultSet rs) throws SQLException {
        Crop crop = new Crop();
        crop.setId(rs.getInt("id"));
        crop.setName(rs.getString("name"));
        crop.setDescription(rs.getString("description"));
        crop.setSeedPrice(rs.getBigDecimal("seed_price"));
        crop.setSellPrice(rs.getBigDecimal("sell_price"));
        crop.setGrowthDays(rs.getInt("growth_days"));
        crop.setSeason(rs.getString("season"));
        crop.setType(rs.getString("type"));
        crop.setQuality(rs.getString("quality"));
        crop.setRegrowthDays(rs.getInt("regrowth_days"));
        crop.setFertilizerEffect(rs.getBigDecimal("fertilizer_effect"));
        crop.setImageUrl(rs.getString("image_url"));
        crop.setIsActive(rs.getBoolean("is_active"));
        crop.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        crop.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        return crop;
    }
}