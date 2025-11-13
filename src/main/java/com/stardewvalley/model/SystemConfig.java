package com.stardewvalley.model;

import java.time.LocalDateTime;

/**
 * 系统配置实体类
 * 对应数据库表：system_config
 * 存储系统的各种配置参数
 */
public class SystemConfig {
    private Integer id;
    private String configKey;
    private String configValue;
    private String configType;
    private String description;
    private Boolean isEditable;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 构造方法
    public SystemConfig() {}

    public SystemConfig(String configKey, String configValue, String configType, String description, Boolean isEditable) {
        this.configKey = configKey;
        this.configValue = configValue;
        this.configType = configType;
        this.description = description;
        this.isEditable = isEditable;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getConfigKey() {
        return configKey;
    }

    public void setConfigKey(String configKey) {
        this.configKey = configKey;
    }

    public String getConfigValue() {
        return configValue;
    }

    public void setConfigValue(String configValue) {
        this.configValue = configValue;
    }

    public String getConfigType() {
        return configType;
    }

    public void setConfigType(String configType) {
        this.configType = configType;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Boolean getIsEditable() {
        return isEditable;
    }

    public void setIsEditable(Boolean isEditable) {
        this.isEditable = isEditable;
    }

    // 兼容DAO调用的命名
    public Boolean isEditable() {
        return isEditable;
    }

    public void setEditable(Boolean editable) {
        this.isEditable = editable;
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
    public boolean isBoolean() {
        return "boolean".equalsIgnoreCase(this.configType);
    }

    public boolean isInteger() {
        return "integer".equalsIgnoreCase(this.configType);
    }

    public boolean isDecimal() {
        return "decimal".equalsIgnoreCase(this.configType);
    }

    public boolean isString() {
        return "string".equalsIgnoreCase(this.configType);
    }

    public boolean getBooleanValue() {
        return Boolean.parseBoolean(this.configValue);
    }

    public int getIntegerValue() {
        try {
            return Integer.parseInt(this.configValue);
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    public double getDecimalValue() {
        try {
            return Double.parseDouble(this.configValue);
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }

    public String getStringValue() {
        return this.configValue;
    }

    public boolean canEdit() {
        return this.isEditable != null && this.isEditable;
    }

    @Override
    public String toString() {
        return "SystemConfig{" +
                "id=" + id +
                ", configKey='" + configKey + '\'' +
                ", configValue='" + configValue + '\'' +
                ", configType='" + configType + '\'' +
                ", isEditable=" + isEditable +
                '}';
    }
}