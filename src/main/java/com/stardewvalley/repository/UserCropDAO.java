package com.stardewvalley.repository;

import com.stardewvalley.model.UserCrop;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.*;
import java.util.Objects;
import java.util.ArrayList;
import java.util.List;

/**
 * 用户农作物数据访问对象
 * 实现用户农作物关系相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class UserCropDAO implements BaseDAO<UserCrop, Integer> {
    
    private static final Logger logger = LoggerFactory.getLogger(UserCropDAO.class);
    private JdbcTemplate jdbcTemplate;

    @Autowired
    public void setDataSource(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO user_crops (user_id, crop_id, amount, planting_date, expected_harvest_date, fertilizer_type, fertilizer_level, growth_stage, current_growth_days, expected_yield, actual_yield, status, notes, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM user_crops WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM user_crops WHERE deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_ID_SQL = "SELECT * FROM user_crops WHERE user_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_AND_STATUS_SQL = "SELECT * FROM user_crops WHERE user_id = ? AND status = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_AND_CROP_ID_SQL = "SELECT * FROM user_crops WHERE user_id = ? AND crop_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_CROP_ID_SQL = "SELECT * FROM user_crops WHERE crop_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_READY_TO_HARVEST_SQL = "SELECT * FROM user_crops WHERE user_id = ? AND status = 'growing' AND expected_harvest_date <= CURDATE() AND deleted = 0 ORDER BY expected_harvest_date";
    private static final String SELECT_GROWING_CROPS_SQL = "SELECT * FROM user_crops WHERE user_id = ? AND status = 'growing' AND deleted = 0 ORDER BY expected_harvest_date";
    private static final String UPDATE_SQL = "UPDATE user_crops SET amount = ?, fertilizer_type = ?, fertilizer_level = ?, growth_stage = ?, current_growth_days = ?, expected_yield = ?, actual_yield = ?, status = ?, notes = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_STATUS_SQL = "UPDATE user_crops SET status = ?, updated_at = ? WHERE id = ?";
    private static final String UPDATE_GROWTH_SQL = "UPDATE user_crops SET growth_stage = ?, current_growth_days = ?, updated_at = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE user_crops SET deleted = 1, updated_at = ? WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM user_crops WHERE deleted = 0";
    private static final String COUNT_BY_USER_SQL = "SELECT COUNT(*) FROM user_crops WHERE user_id = ? AND deleted = 0";
    
    @Override
    public Integer insert(UserCrop userCrop) {
        try {
            return jdbcTemplate.update(INSERT_SQL,
                    userCrop.getUserId(), userCrop.getCropId(), userCrop.getAmount(),
                    Date.valueOf(userCrop.getPlantingDate()), Date.valueOf(userCrop.getExpectedHarvestDate()),
                    userCrop.getFertilizerType(), userCrop.getFertilizerLevel(), userCrop.getGrowthStage(),
                    userCrop.getCurrentGrowthDays(), userCrop.getExpectedYield(), userCrop.getActualYield(),
                    userCrop.getStatus(), userCrop.getNotes(),
                    Timestamp.valueOf(userCrop.getCreatedAt()), Timestamp.valueOf(userCrop.getUpdatedAt()));
        } catch (Exception e) {
            logger.error("插入用户农作物失败", e);
        }
        return null;
    }
    
    @Override
    public UserCrop findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询用户农作物失败: " + id, e);
        }
        return null;
    }
    
    @Override
    public List<UserCrop> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs));
        } catch (Exception e) {
            logger.error("查询所有用户农作物失败", e);
        }
        return new ArrayList<>();
    }
    
    @Override
    public boolean update(UserCrop userCrop) {
        try {
            return jdbcTemplate.update(UPDATE_SQL,
                    userCrop.getAmount(), userCrop.getFertilizerType(), userCrop.getFertilizerLevel(),
                    userCrop.getGrowthStage(), userCrop.getCurrentGrowthDays(), userCrop.getExpectedYield(),
                    userCrop.getActualYield(), userCrop.getStatus(), userCrop.getNotes(),
                    Timestamp.valueOf(userCrop.getUpdatedAt()), userCrop.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新用户农作物失败: " + userCrop.getId(), e);
        }
        return false;
    }
    
    @Override
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("删除用户农作物失败: " + id, e);
        }
        return false;
    }
    
    @Override
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户农作物数量失败", e);
        }
        return 0;
    }
    
    @Override
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public List<UserCrop> findByUserId(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_ID_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), userId);
        } catch (Exception e) {
            logger.error("根据用户ID查询用户农作物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserCrop> findByUserIdAndStatus(Integer userId, String status) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_AND_STATUS_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), userId, status);
        } catch (Exception e) {
            logger.error("根据用户ID和状态查询用户农作物失败: " + userId + ", " + status, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserCrop> findByCropId(Integer cropId) {
        try {
            return jdbcTemplate.query(SELECT_BY_CROP_ID_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), cropId);
        } catch (Exception e) {
            logger.error("根据农作物ID查询用户农作物失败: " + cropId, e);
        }
        return new ArrayList<>();
    }

    public List<UserCrop> findByUserIdAndCropId(Integer userId, Integer cropId) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_AND_CROP_ID_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), userId, cropId);
        } catch (Exception e) {
            logger.error("根据用户ID和作物ID查询用户农作物失败: " + userId + ", " + cropId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserCrop> findReadyToHarvest(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_READY_TO_HARVEST_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), userId);
        } catch (Exception e) {
            logger.error("查询可收获的用户农作物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<UserCrop> findGrowingCrops(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_GROWING_CROPS_SQL, (rs, rowNum) -> mapResultSetToUserCrop(rs), userId);
        } catch (Exception e) {
            logger.error("查询生长中的用户农作物失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public boolean updateStatus(Integer id, String status) {
        try {
            return jdbcTemplate.update(UPDATE_STATUS_SQL, status, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新用户农作物状态失败: " + id + ", " + status, e);
        }
        return false;
    }
    
    public boolean updateGrowth(Integer id, String growthStage, int currentGrowthDays) {
        try {
            return jdbcTemplate.update(UPDATE_GROWTH_SQL, growthStage, currentGrowthDays, Timestamp.valueOf(java.time.LocalDateTime.now()), id) > 0;
        } catch (Exception e) {
            logger.error("更新用户农作物生长状态失败: " + id, e);
        }
        return false;
    }
    
    public long countByUserId(Integer userId) {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_BY_USER_SQL, Long.class, userId);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户农作物数量失败: " + userId, e);
        }
        return 0;
    }
    
    // 辅助方法
    private UserCrop mapResultSetToUserCrop(ResultSet rs) throws SQLException {
        UserCrop userCrop = new UserCrop();
        userCrop.setId(rs.getInt("id"));
        userCrop.setUserId(rs.getInt("user_id"));
        userCrop.setCropId(rs.getInt("crop_id"));
        userCrop.setAmount(rs.getInt("amount"));
        userCrop.setPlantingDate(rs.getDate("planting_date").toLocalDate());
        userCrop.setExpectedHarvestDate(rs.getDate("expected_harvest_date").toLocalDate());
        userCrop.setFertilizerType(rs.getString("fertilizer_type"));
        userCrop.setFertilizerLevel(rs.getInt("fertilizer_level"));
        userCrop.setGrowthStage(rs.getString("growth_stage"));
        userCrop.setCurrentGrowthDays(rs.getInt("current_growth_days"));
        userCrop.setExpectedYield(rs.getInt("expected_yield"));
        userCrop.setActualYield(rs.getInt("actual_yield"));
        userCrop.setStatus(rs.getString("status"));
        userCrop.setNotes(rs.getString("notes"));
        userCrop.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        userCrop.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
        
        return userCrop;
    }
}