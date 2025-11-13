package com.stardewvalley.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 用户实体类
 * 对应数据库表：users
 */
public class User {
    private Integer id;
    private String username;
    private String email;
    private String password;
    private String avatar;
    private Integer level;
    private Integer experience;
    private BigDecimal coins;
    private String farmName;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private LocalDateTime lastLoginAt;
    private Boolean isActive;
    private String role;
    private Integer status;

    // 构造方法
    public User() {}

    public User(String username, String email, String password) {
        this.username = username;
        this.email = email;
        this.password = password;
        this.level = 1;
        this.experience = 0;
        this.coins = BigDecimal.ZERO;
        this.isActive = true;
        this.role = "user";
        this.status = 1;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public Integer getLevel() {
        return level;
    }

    public void setLevel(Integer level) {
        this.level = level;
    }

    public Integer getExperience() {
        return experience;
    }

    public void setExperience(Integer experience) {
        this.experience = experience;
    }

    public BigDecimal getCoins() {
        return coins;
    }

    public void setCoins(BigDecimal coins) {
        this.coins = coins;
    }

    public String getFarmName() {
        return farmName;
    }

    public void setFarmName(String farmName) {
        this.farmName = farmName;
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

    public LocalDateTime getLastLoginAt() {
        return lastLoginAt;
    }

    public void setLastLoginAt(LocalDateTime lastLoginAt) {
        this.lastLoginAt = lastLoginAt;
    }

    // 为兼容DAO/Servlet调用，增加简化命名
    public LocalDateTime getLastLogin() {
        return lastLoginAt;
    }

    public void setLastLogin(LocalDateTime lastLogin) {
        this.lastLoginAt = lastLogin;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    // 辅助方法
    public boolean isAdmin() {
        return "admin".equals(this.role);
    }

    public boolean canLevelUp() {
        return this.experience >= getRequiredExperienceForNextLevel();
    }

    private int getRequiredExperienceForNextLevel() {
        return this.level * 1000;
    }

    public void levelUp() {
        if (canLevelUp()) {
            this.level++;
            this.experience = 0;
        }
    }

    public void addExperience(int exp) {
        this.experience += exp;
        while (canLevelUp()) {
            levelUp();
        }
    }

    public void addCoins(BigDecimal amount) {
        if (this.coins == null) this.coins = BigDecimal.ZERO;
        if (amount != null) this.coins = this.coins.add(amount);
    }

    public boolean spendCoins(BigDecimal amount) {
        if (this.coins == null) this.coins = BigDecimal.ZERO;
        if (amount == null) return false;
        if (this.coins.compareTo(amount) >= 0) {
            this.coins = this.coins.subtract(amount);
            return true;
        }
        return false;
    }

    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", email='" + email + '\'' +
                ", level=" + level +
                ", experience=" + experience +
                ", coins=" + coins +
                ", farmName='" + farmName + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}