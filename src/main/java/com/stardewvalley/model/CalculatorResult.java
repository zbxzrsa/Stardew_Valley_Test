package com.stardewvalley.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 计算器结果实体类
 * 对应数据库表：calculators
 * 存储用户的计算历史
 */
public class CalculatorResult {
    private Integer id;
    private Integer userId;
    private String calculatorType;
    private String itemName;
    private String itemType;
    private Integer amount;
    private BigDecimal totalCost;
    private BigDecimal totalIncome;
    private BigDecimal netProfit;
    private BigDecimal profitRate;
    private String calculationDetails;
    private LocalDateTime createdAt;

    // 关联对象
    private User user;

    // 构造方法
    public CalculatorResult() {}

    public CalculatorResult(Integer userId, String calculatorType, String itemName, 
                          String itemType, Integer amount, BigDecimal totalCost, 
                          BigDecimal totalIncome, BigDecimal netProfit, BigDecimal profitRate) {
        this.userId = userId;
        this.calculatorType = calculatorType;
        this.itemName = itemName;
        this.itemType = itemType;
        this.amount = amount;
        this.totalCost = totalCost;
        this.totalIncome = totalIncome;
        this.netProfit = netProfit;
        this.profitRate = profitRate;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getCalculatorType() {
        return calculatorType;
    }

    public void setCalculatorType(String calculatorType) {
        this.calculatorType = calculatorType;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public String getItemType() {
        return itemType;
    }

    public void setItemType(String itemType) {
        this.itemType = itemType;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public BigDecimal getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(BigDecimal totalCost) {
        this.totalCost = totalCost;
    }

    public BigDecimal getTotalIncome() {
        return totalIncome;
    }

    public void setTotalIncome(BigDecimal totalIncome) {
        this.totalIncome = totalIncome;
    }

    public BigDecimal getNetProfit() {
        return netProfit;
    }

    public void setNetProfit(BigDecimal netProfit) {
        this.netProfit = netProfit;
    }

    public BigDecimal getProfitRate() {
        return profitRate;
    }

    public void setProfitRate(BigDecimal profitRate) {
        this.profitRate = profitRate;
    }

    public String getCalculationDetails() {
        return calculationDetails;
    }

    public void setCalculationDetails(String calculationDetails) {
        this.calculationDetails = calculationDetails;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    // 辅助方法
    public boolean isProfitable() {
        return this.netProfit != null && this.netProfit.compareTo(BigDecimal.ZERO) > 0;
    }

    public boolean isHighProfit() {
        return this.profitRate != null && this.profitRate.compareTo(BigDecimal.valueOf(50)) > 0;
    }

    public String getProfitStatus() {
        if (this.netProfit == null) {
            return "unknown";
        }
        if (this.netProfit.compareTo(BigDecimal.ZERO) > 0) {
            return "profitable";
        } else if (this.netProfit.compareTo(BigDecimal.ZERO) < 0) {
            return "loss";
        } else {
            return "break_even";
        }
    }

    public String getCalculatorTypeDisplay() {
        if (this.calculatorType == null) {
            return "未知";
        }
        switch (this.calculatorType.toLowerCase()) {
            case "crop":
                return "农作物";
            case "animal":
                return "动物产品";
            case "craft":
                return "手工制品";
            default:
                return this.calculatorType;
        }
    }

    @Override
    public String toString() {
        return "CalculatorResult{" +
                "id=" + id +
                ", userId=" + userId +
                ", calculatorType='" + calculatorType + '\'' +
                ", itemName='" + itemName + '\'' +
                ", amount=" + amount +
                ", netProfit=" + netProfit +
                ", profitRate=" + profitRate +
                ", createdAt=" + createdAt +
                '}';
    }
}