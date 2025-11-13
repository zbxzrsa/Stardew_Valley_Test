package com.stardewvalley.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 用户农作物实体类
 * 对应数据库表：user_crops
 * 表示用户种植的农作物
 */
public class UserCrop {
    private Integer id;
    private Integer userId;
    private Integer cropId;
    private Integer amount;
    private LocalDate plantingDate;
    private LocalDate expectedHarvestDate;
    private String fertilizerType;
    private Integer fertilizerLevel;
    private String growthStage;
    private Integer currentGrowthDays;
    private Integer expectedYield;
    private Integer actualYield;
    private String status;
    private String notes;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 关联对象
    private User user;
    private Crop crop;

    // 构造方法
    public UserCrop() {}

    public UserCrop(Integer userId, Integer cropId, Integer amount, LocalDate plantingDate) {
        this.userId = userId;
        this.cropId = cropId;
        this.amount = amount;
        this.plantingDate = plantingDate;
        this.status = "planted";
        this.growthStage = "seed";
        this.currentGrowthDays = 0;
        this.fertilizerType = "none";
        this.fertilizerLevel = 0;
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

    public Integer getCropId() {
        return cropId;
    }

    public void setCropId(Integer cropId) {
        this.cropId = cropId;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public LocalDate getPlantingDate() {
        return plantingDate;
    }

    public void setPlantingDate(LocalDate plantingDate) {
        this.plantingDate = plantingDate;
    }

    public LocalDate getExpectedHarvestDate() {
        return expectedHarvestDate;
    }

    public void setExpectedHarvestDate(LocalDate expectedHarvestDate) {
        this.expectedHarvestDate = expectedHarvestDate;
    }

    public String getFertilizerType() {
        return fertilizerType;
    }

    public void setFertilizerType(String fertilizerType) {
        this.fertilizerType = fertilizerType;
    }

    public Integer getFertilizerLevel() {
        return fertilizerLevel;
    }

    public void setFertilizerLevel(Integer fertilizerLevel) {
        this.fertilizerLevel = fertilizerLevel;
    }

    public String getGrowthStage() {
        return growthStage;
    }

    public void setGrowthStage(String growthStage) {
        this.growthStage = growthStage;
    }

    public Integer getCurrentGrowthDays() {
        return currentGrowthDays;
    }

    public void setCurrentGrowthDays(Integer currentGrowthDays) {
        this.currentGrowthDays = currentGrowthDays;
    }

    public Integer getExpectedYield() {
        return expectedYield;
    }

    public void setExpectedYield(Integer expectedYield) {
        this.expectedYield = expectedYield;
    }

    public Integer getActualYield() {
        return actualYield;
    }

    public void setActualYield(Integer actualYield) {
        this.actualYield = actualYield;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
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

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Crop getCrop() {
        return crop;
    }

    public void setCrop(Crop crop) {
        this.crop = crop;
    }

    // 辅助方法
    public boolean isReadyToHarvest() {
        return "ready".equals(this.status) || "mature".equals(this.growthStage);
    }

    public boolean isGrowing() {
        return "planted".equals(this.status) || "growing".equals(this.status);
    }

    public boolean isWithered() {
        return "withered".equals(this.status);
    }

    public int getRemainingGrowthDays() {
        if (this.crop != null && this.crop.getGrowthDays() != null) {
            int totalDays = this.crop.getGrowthDays();
            return Math.max(0, totalDays - this.currentGrowthDays);
        }
        return 0;
    }

    public void updateGrowthStage() {
        if (this.crop != null && this.crop.getGrowthDays() != null) {
            if (this.currentGrowthDays >= this.crop.getGrowthDays()) {
                this.growthStage = "mature";
                this.status = "ready";
            } else if (this.currentGrowthDays >= this.crop.getGrowthDays() * 0.8) {
                this.growthStage = "flowering";
            } else if (this.currentGrowthDays >= this.crop.getGrowthDays() * 0.5) {
                this.growthStage = "growing";
            } else if (this.currentGrowthDays >= this.crop.getGrowthDays() * 0.2) {
                this.growthStage = "sprout";
            }
        }
    }

    public void harvest() {
        if (isReadyToHarvest()) {
            this.status = "harvested";
            this.actualYield = this.expectedYield;
        }
    }

    public void wither() {
        this.status = "withered";
        this.growthStage = "withered";
    }

    @Override
    public String toString() {
        return "UserCrop{" +
                "id=" + id +
                ", userId=" + userId +
                ", cropId=" + cropId +
                ", amount=" + amount +
                ", plantingDate=" + plantingDate +
                ", status='" + status + '\'' +
                ", growthStage='" + growthStage + '\'' +
                '}';
    }
}