package com.stardewvalley.repository;

import com.stardewvalley.model.CalculatorResult;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.sql.init.dependency.DependsOnDatabaseInitialization;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.Objects;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * 计算器结果数据访问对象
 * 实现计算器结果相关的数据库操作
@DependsOnDatabaseInitialization
 */
@DependsOnDatabaseInitialization
@Repository
public class CalculatorResultDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(CalculatorResultDAO.class);
    private final JdbcTemplate jdbcTemplate;

    public CalculatorResultDAO(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(Objects.requireNonNull(dataSource));
    }
    
    // SQL语句
    private static final String INSERT_SQL = "INSERT INTO calculators (user_id, calculator_type, item_name, item_type, amount, total_cost, total_income, net_profit, profit_rate, calculation_details, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String SELECT_BY_ID_SQL = "SELECT * FROM calculators WHERE id = ? AND deleted = 0";
    private static final String SELECT_ALL_SQL = "SELECT * FROM calculators WHERE deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_ID_SQL = "SELECT * FROM calculators WHERE user_id = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_USER_AND_TYPE_SQL = "SELECT * FROM calculators WHERE user_id = ? AND calculator_type = ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_BY_ITEM_NAME_SQL = "SELECT * FROM calculators WHERE item_name LIKE ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_PROFITABLE_SQL = "SELECT * FROM calculators WHERE user_id = ? AND net_profit > 0 AND deleted = 0 ORDER BY net_profit DESC";
    private static final String SELECT_BY_DATE_RANGE_SQL = "SELECT * FROM calculators WHERE user_id = ? AND created_at BETWEEN ? AND ? AND deleted = 0 ORDER BY created_at DESC";
    private static final String SELECT_TOP_PROFITABLE_SQL = "SELECT * FROM calculators WHERE user_id = ? AND deleted = 0 ORDER BY net_profit DESC LIMIT ?";
    private static final String UPDATE_SQL = "UPDATE calculators SET calculator_type = ?, item_name = ?, item_type = ?, amount = ?, total_cost = ?, total_income = ?, net_profit = ?, profit_rate = ?, calculation_details = ? WHERE id = ?";
    private static final String DELETE_SQL = "UPDATE calculators SET deleted = 1 WHERE id = ?";
    private static final String COUNT_SQL = "SELECT COUNT(*) FROM calculators WHERE deleted = 0";
    private static final String COUNT_BY_USER_SQL = "SELECT COUNT(*) FROM calculators WHERE user_id = ? AND deleted = 0";
    private static final String SUM_PROFIT_BY_USER_SQL = "SELECT SUM(net_profit) FROM calculators WHERE user_id = ? AND deleted = 0";
    private static final String AVG_PROFIT_RATE_BY_USER_SQL = "SELECT AVG(profit_rate) FROM calculators WHERE user_id = ? AND deleted = 0";
    
    public Integer insert(CalculatorResult calculatorResult) {
        try {
            return jdbcTemplate.update(INSERT_SQL, calculatorResult.getUserId(), calculatorResult.getCalculatorType(), calculatorResult.getItemName(), calculatorResult.getItemType(), calculatorResult.getAmount(), calculatorResult.getTotalCost(), calculatorResult.getTotalIncome(), calculatorResult.getNetProfit(), calculatorResult.getProfitRate(), calculatorResult.getCalculationDetails(), Timestamp.valueOf(calculatorResult.getCreatedAt()));
        } catch (Exception e) {
            logger.error("插入计算器结果失败", e);
        }
        return null;
    }
    
    public CalculatorResult findById(Integer id) {
        try {
            return jdbcTemplate.queryForObject(SELECT_BY_ID_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), id);
        } catch (Exception e) {
            logger.error("根据ID查询计算器结果失败: " + id, e);
        }
        return null;
    }
    
    public List<CalculatorResult> findAll() {
        try {
            return jdbcTemplate.query(SELECT_ALL_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs));
        } catch (Exception e) {
            logger.error("查询所有计算器结果失败", e);
        }
        return new ArrayList<>();
    }
    
    public boolean update(CalculatorResult calculatorResult) {
        try {
            return jdbcTemplate.update(UPDATE_SQL, calculatorResult.getCalculatorType(), calculatorResult.getItemName(), calculatorResult.getItemType(), calculatorResult.getAmount(), calculatorResult.getTotalCost(), calculatorResult.getTotalIncome(), calculatorResult.getNetProfit(), calculatorResult.getProfitRate(), calculatorResult.getCalculationDetails(), calculatorResult.getId()) > 0;
        } catch (Exception e) {
            logger.error("更新计算器结果失败: " + calculatorResult.getId(), e);
        }
        return false;
    }
    
    public boolean deleteById(Integer id) {
        try {
            return jdbcTemplate.update(DELETE_SQL, id) > 0;
        } catch (Exception e) {
            logger.error("删除计算器结果失败: " + id, e);
        }
        return false;
    }
    
    public long count() {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_SQL, Long.class);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计计算器结果数量失败", e);
        }
        return 0;
    }
    
    public boolean exists(Integer id) {
        return findById(id) != null;
    }
    
    // 自定义方法
    public List<CalculatorResult> findByUserId(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_ID_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), userId);
        } catch (Exception e) {
            logger.error("根据用户ID查询计算器结果失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<CalculatorResult> findByUserIdAndType(Integer userId, String calculatorType) {
        try {
            return jdbcTemplate.query(SELECT_BY_USER_AND_TYPE_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), userId, calculatorType);
        } catch (Exception e) {
            logger.error("根据用户ID和类型查询计算器结果失败: " + userId + ", " + calculatorType, e);
        }
        return new ArrayList<>();
    }
    
    public List<CalculatorResult> searchByItemName(String keyword) {
        try {
            return jdbcTemplate.query(SELECT_BY_ITEM_NAME_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), "%" + keyword + "%");
        } catch (Exception e) {
            logger.error("根据物品名称搜索计算器结果失败: " + keyword, e);
        }
        return new ArrayList<>();
    }
    
    public List<CalculatorResult> findProfitableCalculations(Integer userId) {
        try {
            return jdbcTemplate.query(SELECT_PROFITABLE_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), userId);
        } catch (Exception e) {
            logger.error("查询盈利的计算器结果失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<CalculatorResult> findByDateRange(Integer userId, LocalDateTime startDate, LocalDateTime endDate) {
        try {
            return jdbcTemplate.query(SELECT_BY_DATE_RANGE_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), userId, Timestamp.valueOf(startDate), Timestamp.valueOf(endDate));
        } catch (Exception e) {
            logger.error("根据日期范围查询计算器结果失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public List<CalculatorResult> findTopProfitable(Integer userId, int limit) {
        try {
            return jdbcTemplate.query(SELECT_TOP_PROFITABLE_SQL, (rs, rowNum) -> mapResultSetToCalculatorResult(rs), userId, limit);
        } catch (Exception e) {
            logger.error("查询最盈利的计算器结果失败: " + userId, e);
        }
        return new ArrayList<>();
    }
    
    public long countByUserId(Integer userId) {
        try {
            Long result = jdbcTemplate.queryForObject(COUNT_BY_USER_SQL, Long.class, userId);
            return result != null ? result : 0L;
        } catch (Exception e) {
            logger.error("统计用户计算器结果数量失败: " + userId, e);
        }
        return 0;
    }
    
    public BigDecimal sumProfitByUserId(Integer userId) {
        try {
            BigDecimal result = jdbcTemplate.queryForObject(SUM_PROFIT_BY_USER_SQL, BigDecimal.class, userId);
            return result != null ? result : BigDecimal.ZERO;
        } catch (Exception e) {
            logger.error("统计用户总利润失败: " + userId, e);
        }
        return BigDecimal.ZERO;
    }
    
    public BigDecimal avgProfitRateByUserId(Integer userId) {
        try {
            BigDecimal result = jdbcTemplate.queryForObject(AVG_PROFIT_RATE_BY_USER_SQL, BigDecimal.class, userId);
            return result != null ? result : BigDecimal.ZERO;
        } catch (Exception e) {
            logger.error("统计用户平均利润率失败: " + userId, e);
        }
        return BigDecimal.ZERO;
    }
    
    // 辅助方法
    private CalculatorResult mapResultSetToCalculatorResult(ResultSet rs) throws SQLException {
        CalculatorResult result = new CalculatorResult();
        result.setId(rs.getInt("id"));
        result.setUserId(rs.getInt("user_id"));
        result.setCalculatorType(rs.getString("calculator_type"));
        result.setItemName(rs.getString("item_name"));
        result.setItemType(rs.getString("item_type"));
        result.setAmount(rs.getInt("amount"));
        result.setTotalCost(rs.getBigDecimal("total_cost"));
        result.setTotalIncome(rs.getBigDecimal("total_income"));
        result.setNetProfit(rs.getBigDecimal("net_profit"));
        result.setProfitRate(rs.getBigDecimal("profit_rate"));
        result.setCalculationDetails(rs.getString("calculation_details"));
        result.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        
        return result;
    }
}