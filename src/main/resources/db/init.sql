-- 星露谷物语网站数据库初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS stardewvalley CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE stardewvalley;

-- 用户表
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    avatar_url VARCHAR(255),
    farm_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

-- 农作物表
CREATE TABLE crops (
    crop_id INT PRIMARY KEY AUTO_INCREMENT,
    crop_name VARCHAR(100) NOT NULL,
    seed_price INT NOT NULL,
    sell_price INT NOT NULL,
    growth_time INT NOT NULL COMMENT '生长天数',
    seasons VARCHAR(50) COMMENT '适用季节，如：spring,summer,fall',
    quality_bonus DECIMAL(3,2) DEFAULT 1.0 COMMENT '品质加成系数',
    description TEXT,
    image_url VARCHAR(255)
);

-- 动物表
CREATE TABLE animals (
    animal_id INT PRIMARY KEY AUTO_INCREMENT,
    animal_name VARCHAR(100) NOT NULL,
    animal_type VARCHAR(50) NOT NULL COMMENT '如牛、鸡、羊等',
    buy_price INT NOT NULL,
    daily_produce VARCHAR(100) COMMENT '日常产出物品',
    seasons VARCHAR(50) COMMENT '适用季节',
    building_type VARCHAR(50) COMMENT '需要建筑类型，如：鸡舍、畜棚',
    productivity_level INT DEFAULT 1 COMMENT '生产力等级',
    image_url VARCHAR(255)
);

-- 用户农作物记录表
CREATE TABLE user_crops (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    crop_id INT NOT NULL,
    planted_amount INT NOT NULL,
    planted_date DATE,
    harvest_date DATE,
    quality VARCHAR(20) DEFAULT 'normal' COMMENT 'normal, silver, gold, iridium',
    fertilizer_type VARCHAR(50),
    total_profit INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (crop_id) REFERENCES crops(crop_id)
);

-- 用户动物记录表
CREATE TABLE user_animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    animal_id INT NOT NULL,
    animal_count INT NOT NULL DEFAULT 1,
    purchase_date DATE,
    happiness_level INT DEFAULT 100,
    productivity INT DEFAULT 100,
    nickname VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (animal_id) REFERENCES animals(animal_id)
);

-- 计算器记录表
CREATE TABLE calculators (
    calc_id INT PRIMARY KEY AUTO_INCREMENT,
    calc_type VARCHAR(50) NOT NULL COMMENT 'crop or animal',
    user_id INT NOT NULL,
    parameters JSON COMMENT '计算参数，JSON格式存储',
    result JSON COMMENT '计算结果，JSON格式存储',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 系统配置表
CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建索引
CREATE INDEX idx_username ON users(username);
CREATE INDEX idx_email ON users(email);
CREATE INDEX idx_user_crops_user_id ON user_crops(user_id);
CREATE INDEX idx_user_crops_crop_id ON user_crops(crop_id);
CREATE INDEX idx_user_crops_planted_date ON user_crops(planted_date);
CREATE INDEX idx_user_animals_user_id ON user_animals(user_id);
CREATE INDEX idx_user_animals_animal_id ON user_animals(animal_id);
CREATE INDEX idx_calculators_user_id ON calculators(user_id);
CREATE INDEX idx_calculators_calc_type ON calculators(calc_type);

-- 插入基础农作物数据
INSERT INTO crops (crop_name, seed_price, sell_price, growth_time, seasons, quality_bonus, description) VALUES
('防风草', 20, 35, 4, 'spring', 1.2, '春季基础作物，生长周期短'),
('土豆', 50, 80, 6, 'spring', 1.3, '春季经济作物，有几率双倍收获'),
('草莓', 100, 120, 8, 'spring', 1.5, '春季高价值作物，可重复收获'),
('蓝莓', 80, 50, 13, 'summer', 1.4, '夏季高价值作物，可重复收获'),
('玉米', 150, 50, 14, 'summer,fall', 1.3, '夏秋两季作物，可重复收获'),
('南瓜', 100, 320, 13, 'fall', 1.6, '秋季高价值作物'),
('蔓越莓', 240, 75, 7, 'fall', 1.4, '秋季经济作物，可重复收获'),
('古代种子', 1000, 750, 28, 'spring,summer,fall', 2.0, '稀有作物，超高价值'),
('杨桃', 400, 800, 13, 'summer', 1.8, '夏季超高价值作物'),
('甜豌豆', 60, 40, 6, 'summer', 1.2, '夏季基础作物');

-- 插入基础动物数据
INSERT INTO animals (animal_name, animal_type, buy_price, daily_produce, seasons, building_type, productivity_level) VALUES
('小鸡', '鸡', 800, '鸡蛋', 'all', '鸡舍', 1),
('鸭子', '鸭', 1200, '鸭蛋', 'all', '鸡舍', 2),
('兔子', '兔', 8000, '兔毛', 'all', '鸡舍', 3),
('奶牛', '牛', 1500, '牛奶', 'all', '畜棚', 2),
('山羊', '山羊', 4000, '羊奶', 'all', '畜棚', 3),
('绵羊', '绵羊', 8000, '羊毛', 'all', '畜棚', 3),
('猪', '猪', 16000, '松露', 'all', '畜棚', 4);

-- 插入系统配置
INSERT INTO system_config (config_key, config_value, description) VALUES
('site_name', '星露谷物语综合网站', '网站名称'),
('max_login_attempts', '5', '最大登录尝试次数'),
('session_timeout', '1800', '会话超时时间（秒）'),
('crop_calculator_enabled', 'true', '农作物计算器是否启用'),
('animal_calculator_enabled', 'true', '动物计算器是否启用'),
('default_crop_quality_bonus', '1.0', '默认农作物品质加成'),
('default_animal_productivity', '100', '默认动物生产力'),
('farming_level_bonus_per_level', '0.02', '每级农业技能加成比例'),
('max_farming_level', '10', '最大农业技能等级'),
('base_fertilizer_bonus', '0.1', '基础肥料加成');

-- 创建管理员用户（密码：admin123）
INSERT INTO users (username, password, email, farm_name, is_active) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE6DgZMBqEQiS5DGG', 'admin@stardewvalley.com', '星露谷农场', TRUE);

-- 创建测试用户（密码：user123）
INSERT INTO users (username, password, email, farm_name, is_active) VALUES
('testuser', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE6DgZMBqEQiS5DGG', 'test@example.com', '测试农场', TRUE);

-- 插入一些测试数据
INSERT INTO user_crops (user_id, crop_id, planted_amount, planted_date, harvest_date, quality, fertilizer_type, total_profit) VALUES
(1, 1, 100, '2024-03-01', '2024-03-05', 'gold', 'quality', 4200),
(1, 2, 50, '2024-03-10', '2024-03-16', 'silver', 'basic', 2600),
(2, 3, 20, '2024-03-15', '2024-03-23', 'iridium', 'deluxe', 3600);

INSERT INTO user_animals (user_id, animal_id, animal_count, purchase_date, happiness_level, productivity, nickname) VALUES
(1, 1, 12, '2024-02-01', 95, 110, '小鸡群'),
(1, 4, 8, '2024-02-15', 90, 105, '奶牛群'),
(2, 2, 4, '2024-03-01', 88, 98, '鸭鸭队');

INSERT INTO calculators (calc_type, user_id, parameters, result) VALUES
('crop', 1, '{"crop_id": 1, "amount": 100, "fertilizer": "quality", "level": 5}', '{"base_profit": 3500, "expected_profit": 4200, "roi": 110}'),
('animal', 1, '{"animal_id": 1, "count": 12, "happiness": 95}', '{"daily_profit": 480, "monthly_profit": 14400}');