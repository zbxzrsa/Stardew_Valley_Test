package com.stardewvalley.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 用户动物实体类
 * 对应数据库表：user_animals
 * 表示用户领养的动物
 */
public class UserAnimal {
    private Integer id;
    private Integer userId;
    private Integer animalId;
    private String animalName;
    private Integer happiness;
    private Integer health;
    private LocalDate adoptDate;
    private LocalDate lastFeedDate;
    private LocalDate lastPetDate;
    private Boolean isProducing;
    private Integer productionCount;
    private String status;
    private String notes;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 关联对象
    private User user;
    private Animal animal;

    // 构造方法
    public UserAnimal() {}

    public UserAnimal(Integer userId, Integer animalId, String animalName) {
        this.userId = userId;
        this.animalId = animalId;
        this.animalName = animalName;
        this.happiness = 50;
        this.health = 100;
        this.adoptDate = LocalDate.now();
        this.isProducing = false;
        this.productionCount = 0;
        this.status = "active";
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

    public Integer getAnimalId() {
        return animalId;
    }

    public void setAnimalId(Integer animalId) {
        this.animalId = animalId;
    }

    public String getAnimalName() {
        return animalName;
    }

    public void setAnimalName(String animalName) {
        this.animalName = animalName;
    }

    public Integer getHappiness() {
        return happiness;
    }

    public void setHappiness(Integer happiness) {
        this.happiness = Math.max(0, Math.min(100, happiness));
    }

    public Integer getHealth() {
        return health;
    }

    public void setHealth(Integer health) {
        this.health = Math.max(0, Math.min(100, health));
    }

    public LocalDate getAdoptDate() {
        return adoptDate;
    }

    public void setAdoptDate(LocalDate adoptDate) {
        this.adoptDate = adoptDate;
    }

    public LocalDate getLastFeedDate() {
        return lastFeedDate;
    }

    public void setLastFeedDate(LocalDate lastFeedDate) {
        this.lastFeedDate = lastFeedDate;
    }

    public LocalDate getLastPetDate() {
        return lastPetDate;
    }

    public void setLastPetDate(LocalDate lastPetDate) {
        this.lastPetDate = lastPetDate;
    }

    public Boolean getIsProducing() {
        return isProducing;
    }

    public void setIsProducing(Boolean isProducing) {
        this.isProducing = isProducing;
    }

    public Integer getProductionCount() {
        return productionCount;
    }

    public void setProductionCount(Integer productionCount) {
        this.productionCount = productionCount;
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

    public Animal getAnimal() {
        return animal;
    }

    public void setAnimal(Animal animal) {
        this.animal = animal;
    }

    // 辅助方法
    public boolean isHappy() {
        return this.happiness >= 70;
    }

    public boolean isHealthy() {
        return this.health >= 80;
    }

    public boolean canProduce() {
        return "active".equals(this.status) && isHappy() && isHealthy() && this.animal != null && this.animal.canProduce();
    }

    public void feed() {
        LocalDate today = LocalDate.now();
        if (this.lastFeedDate == null || !this.lastFeedDate.equals(today)) {
            this.happiness = Math.min(100, this.happiness + 10);
            this.health = Math.min(100, this.health + 5);
            this.lastFeedDate = today;
        }
    }

    public void pet() {
        LocalDate today = LocalDate.now();
        if (this.lastPetDate == null || !this.lastPetDate.equals(today)) {
            this.happiness = Math.min(100, this.happiness + 5);
            this.lastPetDate = today;
        }
    }

    public void produce() {
        if (canProduce()) {
            this.isProducing = true;
            this.productionCount++;
            this.happiness = Math.max(0, this.happiness - 2);
        }
    }

    public void decreaseHappiness() {
        LocalDate today = LocalDate.now();
        if (this.lastFeedDate == null || this.lastFeedDate.isBefore(today.minusDays(1))) {
            this.happiness = Math.max(0, this.happiness - 5);
        }
        if (this.lastPetDate == null || this.lastPetDate.isBefore(today.minusDays(2))) {
            this.happiness = Math.max(0, this.happiness - 3);
        }
    }

    public void decreaseHealth() {
        if (this.happiness < 30) {
            this.health = Math.max(0, this.health - 2);
        }
    }

    public void dailyUpdate() {
        decreaseHappiness();
        decreaseHealth();
        if (canProduce()) {
            produce();
        }
    }

    public boolean needsAttention() {
        return this.happiness < 50 || this.health < 80;
    }

    @Override
    public String toString() {
        return "UserAnimal{" +
                "id=" + id +
                ", userId=" + userId +
                ", animalId=" + animalId +
                ", animalName='" + animalName + '\'' +
                ", happiness=" + happiness +
                ", health=" + health +
                ", status='" + status + '\'' +
                '}';
    }
}