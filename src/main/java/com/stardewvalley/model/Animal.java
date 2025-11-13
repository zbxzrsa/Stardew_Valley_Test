package com.stardewvalley.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 动物实体类
 * 对应数据库表：animals
 */
public class Animal {
    private Integer id;
    private String name;
    private String description;
    private String type;
    private String category;
    private BigDecimal purchasePrice;
    private String productName;
    private BigDecimal productPrice;
    private Integer baseHappiness;
    private String housingType;
    private String feedingRequirements;
    private String happinessFactors;
    private String imageUrl;
    private Boolean isActive;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 构造方法
    public Animal() {}

    public Animal(String name, String description, String type, String category,
                  BigDecimal purchasePrice, String productName, BigDecimal productPrice, String housingType) {
        this.name = name;
        this.description = description;
        this.type = type;
        this.category = category;
        this.purchasePrice = purchasePrice;
        this.productName = productName;
        this.productPrice = productPrice;
        this.housingType = housingType;
        this.baseHappiness = 50;
        this.isActive = true;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public BigDecimal getPurchasePrice() {
        return purchasePrice;
    }

    public void setPurchasePrice(BigDecimal purchasePrice) {
        this.purchasePrice = purchasePrice;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public BigDecimal getProductPrice() {
        return productPrice;
    }

    public void setProductPrice(BigDecimal productPrice) {
        this.productPrice = productPrice;
    }

    public Integer getBaseHappiness() {
        return baseHappiness;
    }

    public void setBaseHappiness(Integer baseHappiness) {
        this.baseHappiness = baseHappiness;
    }

    public String getHousingType() {
        return housingType;
    }

    public void setHousingType(String housingType) {
        this.housingType = housingType;
    }

    public String getFeedingRequirements() {
        return feedingRequirements;
    }

    public void setFeedingRequirements(String feedingRequirements) {
        this.feedingRequirements = feedingRequirements;
    }

    public String getHappinessFactors() {
        return happinessFactors;
    }

    public void setHappinessFactors(String happinessFactors) {
        this.happinessFactors = happinessFactors;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

    // 辅助方法
    public BigDecimal getDailyProfit() {
        if (this.productPrice != null) {
            return this.productPrice;
        }
        return BigDecimal.ZERO;
    }

    public BigDecimal getMonthlyProfit() {
        return getDailyProfit().multiply(BigDecimal.valueOf(28)); // 假设每月28天
    }

    public boolean isCoopAnimal() {
        return "coop".equalsIgnoreCase(this.housingType);
    }

    public boolean isBarnAnimal() {
        return "barn".equalsIgnoreCase(this.housingType);
    }

    public boolean canProduce() {
        return this.productName != null && !this.productName.isEmpty() && this.productPrice != null;
    }

    @Override
    public String toString() {
        return "Animal{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", type='" + type + '\'' +
                ", category='" + category + '\'' +
                ", purchasePrice=" + purchasePrice +
                ", productName='" + productName + '\'' +
                ", productPrice=" + productPrice +
                ", housingType='" + housingType + '\'' +
                '}';
    }
}