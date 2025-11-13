package com.stardewvalley.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;

/**
 * 农作物实体类
 * 对应数据库表：crops
 */
public class Crop {
    private Integer id;
    private String name;
    private String description;
    private BigDecimal seedPrice;
    private BigDecimal sellPrice;
    private Integer growthDays;
    private String season;
    private String type;
    private String quality;
    private Integer regrowthDays;
    private BigDecimal fertilizerEffect;
    private String imageUrl;
    private Boolean isActive;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 构造方法
    public Crop() {}

    public Crop(String name, String description, BigDecimal seedPrice, BigDecimal sellPrice,
                Integer growthDays, String season, String type) {
        this.name = name;
        this.description = description;
        this.seedPrice = seedPrice;
        this.sellPrice = sellPrice;
        this.growthDays = growthDays;
        this.season = season;
        this.type = type;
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

    public BigDecimal getSeedPrice() {
        return seedPrice;
    }

    public void setSeedPrice(BigDecimal seedPrice) {
        this.seedPrice = seedPrice;
    }

    public BigDecimal getSellPrice() {
        return sellPrice;
    }

    public void setSellPrice(BigDecimal sellPrice) {
        this.sellPrice = sellPrice;
    }

    public Integer getGrowthDays() {
        return growthDays;
    }

    public void setGrowthDays(Integer growthDays) {
        this.growthDays = growthDays;
    }

    public String getSeason() {
        return season;
    }

    public void setSeason(String season) {
        this.season = season;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getQuality() {
        return quality;
    }

    public void setQuality(String quality) {
        this.quality = quality;
    }

    public Integer getRegrowthDays() {
        return regrowthDays;
    }

    public void setRegrowthDays(Integer regrowthDays) {
        this.regrowthDays = regrowthDays;
    }

    public BigDecimal getFertilizerEffect() {
        return fertilizerEffect;
    }

    public void setFertilizerEffect(BigDecimal fertilizerEffect) {
        this.fertilizerEffect = fertilizerEffect;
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
    public boolean isAvailableInSeason(String currentSeason) {
        return this.season != null && this.season.toLowerCase().contains(currentSeason.toLowerCase());
    }

    public BigDecimal getProfitPerDay() {
        if (this.sellPrice != null && this.seedPrice != null && this.growthDays != null && this.growthDays > 0) {
            BigDecimal profit = this.sellPrice.subtract(this.seedPrice);
            return profit.divide(BigDecimal.valueOf(this.growthDays), 4, RoundingMode.HALF_UP);
        }
        return BigDecimal.ZERO;
    }

    public BigDecimal getProfitMargin() {
        if (this.seedPrice != null && this.sellPrice != null && this.seedPrice.compareTo(BigDecimal.ZERO) > 0) {
            BigDecimal profit = this.sellPrice.subtract(this.seedPrice);
            return profit.divide(this.seedPrice, 4, RoundingMode.HALF_UP).multiply(BigDecimal.valueOf(100));
        }
        return BigDecimal.ZERO;
    }

    public boolean canRegrow() {
        return this.regrowthDays != null && this.regrowthDays > 0;
    }

    @Override
    public String toString() {
        return "Crop{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", seedPrice=" + seedPrice +
                ", sellPrice=" + sellPrice +
                ", growthDays=" + growthDays +
                ", season='" + season + '\'' +
                ", type='" + type + '\'' +
                '}';
    }
}