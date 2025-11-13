-- 星露谷物语助手数据库结构
-- 数据库: stardew_valley
-- 字符集: utf8mb4
-- 排序规则: utf8mb4_unicode_ci

-- 创建数据库
CREATE DATABASE IF NOT EXISTS stardew_valley 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE stardew_valley;

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码（加密存储）',
    nickname VARCHAR(100) COMMENT '昵称',
    email VARCHAR(100) UNIQUE COMMENT '邮箱地址',
    phone VARCHAR(20) COMMENT '手机号码',
    gender TINYINT COMMENT '性别：0-未知，1-男，2-女',
    birthday DATE COMMENT '生日',
    location VARCHAR(100) COMMENT '所在地',
    bio TEXT COMMENT '个人简介',
    avatar_url VARCHAR(255) COMMENT '头像URL',
    role ENUM('USER', 'ADMIN') DEFAULT 'USER' COMMENT '角色',
    status ENUM('ACTIVE', 'INACTIVE', 'BANNED') DEFAULT 'ACTIVE' COMMENT '状态',
    email_verified BOOLEAN DEFAULT FALSE COMMENT '邮箱验证状态',
    last_login DATETIME COMMENT '最后登录时间',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 作物表
CREATE TABLE IF NOT EXISTS crops (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL COMMENT '作物名称',
    season ENUM('Spring', 'Summer', 'Fall', 'Winter', 'All') NOT NULL COMMENT '季节',
    growth_time INT NOT NULL COMMENT '生长时间（天）',
    seed_cost INT NOT NULL COMMENT '种子成本',
    sell_price INT NOT NULL COMMENT '出售价格',
    regrowth_time INT DEFAULT 0 COMMENT '再生长时间（天）',
    is_greenhouse BOOLEAN DEFAULT FALSE COMMENT '是否支持温室种植',
    description TEXT COMMENT '描述',
    image_url VARCHAR(255) COMMENT '图片URL',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_season (season),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='作物表';

-- 动物表
CREATE TABLE IF NOT EXISTS animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL COMMENT '动物名称',
    type ENUM('Coop', 'Barn', 'Special') NOT NULL COMMENT '类型',
    cost INT NOT NULL COMMENT '购买成本',
    daily_profit INT NOT NULL COMMENT '每日利润',
    happiness_increase INT DEFAULT 0 COMMENT '快乐度增加',
    friendship_increase INT DEFAULT 0 COMMENT '友谊度增加',
    description TEXT COMMENT '描述',
    image_url VARCHAR(255) COMMENT '图片URL',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_type (type),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='动物表';

-- 用户作物记录表
CREATE TABLE IF NOT EXISTS user_crops (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    crop_id INT NOT NULL COMMENT '作物ID',
    quantity INT NOT NULL DEFAULT 1 COMMENT '数量',
    fertilizer VARCHAR(50) COMMENT '肥料类型',
    farming_level INT DEFAULT 0 COMMENT '农业等级',
    profession VARCHAR(50) COMMENT '职业',
    season VARCHAR(20) COMMENT '种植季节',
    planting_days INT COMMENT '种植天数',
    is_greenhouse BOOLEAN DEFAULT FALSE COMMENT '是否温室种植',
    total_profit DECIMAL(10,2) COMMENT '总利润',
    daily_profit DECIMAL(10,2) COMMENT '每日利润',
    roi DECIMAL(5,2) COMMENT '投资回报率',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (crop_id) REFERENCES crops(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_crop_id (crop_id),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户作物记录表';

-- 用户动物记录表
CREATE TABLE IF NOT EXISTS user_animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    animal_id INT NOT NULL COMMENT '动物ID',
    quantity INT NOT NULL DEFAULT 1 COMMENT '数量',
    housing_type VARCHAR(50) COMMENT '住房类型',
    happiness INT DEFAULT 0 COMMENT '快乐度',
    friendship INT DEFAULT 0 COMMENT '友谊度',
    farming_days INT COMMENT '养殖天数',
    has_auto_feeder BOOLEAN DEFAULT FALSE COMMENT '是否有自动喂食器',
    has_heater BOOLEAN DEFAULT FALSE COMMENT '是否有加热器',
    has_milker BOOLEAN DEFAULT FALSE COMMENT '是否有挤奶器',
    has_shears BOOLEAN DEFAULT FALSE COMMENT '是否有剪刀',
    profession_bonus VARCHAR(100) COMMENT '职业加成',
    total_profit DECIMAL(10,2) COMMENT '总利润',
    daily_profit DECIMAL(10,2) COMMENT '每日利润',
    roi DECIMAL(5,2) COMMENT '投资回报率',
    payback_days INT COMMENT '回本天数',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (animal_id) REFERENCES animals(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_animal_id (animal_id),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户动物记录表';

-- 计算器结果表
CREATE TABLE IF NOT EXISTS calculator_results (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    calculator_type ENUM('CROP', 'ANIMAL') NOT NULL COMMENT '计算器类型',
    item_id INT NOT NULL COMMENT '项目ID（作物或动物）',
    item_name VARCHAR(100) NOT NULL COMMENT '项目名称',
    parameters JSON COMMENT '计算参数',
    results JSON COMMENT '计算结果',
    total_profit DECIMAL(10,2) COMMENT '总利润',
    daily_profit DECIMAL(10,2) COMMENT '每日利润',
    roi DECIMAL(5,2) COMMENT '投资回报率',
    calculation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '计算时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_calculator_type (calculator_type),
    INDEX idx_calculation_date (calculation_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='计算器结果表';

-- 系统配置表
CREATE TABLE IF NOT EXISTS system_config (
    id INT PRIMARY KEY AUTO_INCREMENT,
    config_key VARCHAR(100) UNIQUE NOT NULL COMMENT '配置键',
    config_value TEXT COMMENT '配置值',
    description TEXT COMMENT '描述',
    is_public BOOLEAN DEFAULT FALSE COMMENT '是否公开',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_config_key (config_key),
    INDEX idx_is_public (is_public)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- 用户会话表（可选，用于会话管理）
CREATE TABLE IF NOT EXISTS user_sessions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    session_id VARCHAR(255) UNIQUE NOT NULL COMMENT '会话ID',
    ip_address VARCHAR(45) COMMENT 'IP地址',
    user_agent TEXT COMMENT '用户代理',
    expires_at DATETIME NOT NULL COMMENT '过期时间',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_session_id (session_id),
    INDEX idx_user_id (user_id),
    INDEX idx_expires_at (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户会话表';

-- 用户反馈表
CREATE TABLE IF NOT EXISTS user_feedback (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT COMMENT '用户ID（可选）',
    feedback_type VARCHAR(50) NOT NULL COMMENT '反馈类型',
    title VARCHAR(200) NOT NULL COMMENT '标题',
    content TEXT NOT NULL COMMENT '内容',
    contact_info VARCHAR(100) COMMENT '联系信息',
    status ENUM('PENDING', 'PROCESSING', 'RESOLVED', 'CLOSED') DEFAULT 'PENDING' COMMENT '状态',
    admin_reply TEXT COMMENT '管理员回复',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_feedback_type (feedback_type),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户反馈表';

-- 插入默认数据

-- 插入默认系统配置
INSERT INTO system_config (config_key, config_value, description, is_public) VALUES
('site.name', '星露谷物语助手', '网站名称', TRUE),
('site.version', '1.0.0', '网站版本', TRUE),
('site.description', '专业的星露谷物语游戏辅助工具', '网站描述', TRUE),
('calculator.max_quantity', '999', '计算器最大数量', FALSE),
('session.timeout', '1800', '会话超时时间（秒）', FALSE),
('upload.max_size', '5242880', '上传文件最大大小（字节）', FALSE),
('pagination.page_size', '20', '分页每页记录数', FALSE);

-- 插入默认作物数据
INSERT INTO crops (name, season, growth_time, seed_cost, sell_price, regrowth_time, is_greenhouse, description) VALUES
('防风草', 'Spring', 4, 20, 35, 0, FALSE, '春季基础作物，生长周期短'),
('土豆', 'Spring', 6, 50, 80, 0, FALSE, '春季常见作物，有双倍收获几率'),
('花椰菜', 'Spring', 12, 80, 175, 0, FALSE, '春季高价值作物'),
('草莓', 'Spring', 8, 100, 120, 4, FALSE, '春季特殊作物，可重复收获'),
('蓝莓', 'Summer', 13, 80, 50, 4, FALSE, '夏季浆果，可重复收获'),
('玉米', 'Summer', 14, 150, 50, 4, TRUE, '夏季和秋季都可种植，可重复收获'),
('西红柿', 'Summer', 11, 50, 60, 4, FALSE, '夏季常见作物，可重复收获'),
('辣椒', 'Summer', 5, 40, 40, 3, FALSE, '夏季作物，可重复收获'),
('南瓜', 'Fall', 13, 100, 320, 0, FALSE, '秋季高价值作物'),
('茄子', 'Fall', 5, 20, 60, 5, FALSE, '秋季作物，可重复收获'),
('山药', 'Fall', 10, 60, 160, 0, FALSE, '秋季作物'),
('蔓越莓', 'Fall', 7, 240, 75, 5, FALSE, '秋季特殊作物，可重复收获'),
('古代种子', 'All', 28, 0, 550, 7, TRUE, '珍贵古代作物，四季都可种植'),
('杨桃', 'Summer', 13, 400, 750, 0, FALSE, '夏季高价值作物');

-- 插入默认动物数据
INSERT INTO animals (name, type, cost, daily_profit, happiness_increase, friendship_increase, description) VALUES
('鸡', 'Coop', 800, 50, 5, 5, '基础鸡舍动物，每天产蛋'),
('鸭', 'Coop', 1200, 95, 5, 5, '高级鸡舍动物，产蛋和羽毛'),
('兔子', 'Coop', 8000, 340, 5, 5, '豪华鸡舍动物，产毛皮'),
('恐龙', 'Coop', 0, 350, 5, 5, '特殊鸡舍动物，产蛋'),
('奶牛', 'Barn', 1500, 150, 5, 5, '基础牛舍动物，产奶'),
('山羊', 'Barn', 4000, 225, 5, 5, '高级牛舍动物，产奶'),
('绵羊', 'Barn', 8000, 340, 5, 5, '豪华牛舍动物，产羊毛'),
('猪', 'Barn', 16000, 1000, 5, 5, '豪华牛舍动物，寻松露');

-- 创建视图（可选）

-- 用户统计视图
CREATE VIEW user_statistics AS
SELECT 
    u.id,
    u.username,
    u.nickname,
    u.created_at,
    u.last_login,
    COUNT(DISTINCT uc.id) as crop_calculations,
    COUNT(DISTINCT ua.id) as animal_calculations,
    COUNT(DISTINCT cr.id) as total_calculations,
    COALESCE(SUM(cr.total_profit), 0) as total_calculated_profit
FROM users u
LEFT JOIN user_crops uc ON u.id = uc.user_id
LEFT JOIN user_animals ua ON u.id = ua.user_id
LEFT JOIN calculator_results cr ON u.id = cr.user_id
GROUP BY u.id;

-- 作物统计视图
CREATE VIEW crop_statistics AS
SELECT 
    c.id,
    c.name,
    c.season,
    COUNT(DISTINCT uc.user_id) as user_count,
    COUNT(DISTINCT uc.id) as calculation_count,
    AVG(uc.total_profit) as avg_profit,
    AVG(uc.daily_profit) as avg_daily_profit,
    AVG(uc.roi) as avg_roi
FROM crops c
LEFT JOIN user_crops uc ON c.id = uc.crop_id
GROUP BY c.id;

-- 动物统计视图
CREATE VIEW animal_statistics AS
SELECT 
    a.id,
    a.name,
    a.type,
    COUNT(DISTINCT ua.user_id) as user_count,
    COUNT(DISTINCT ua.id) as calculation_count,
    AVG(ua.total_profit) as avg_profit,
    AVG(ua.daily_profit) as avg_daily_profit,
    AVG(ua.roi) as avg_roi,
    AVG(ua.payback_days) as avg_payback_days
FROM animals a
LEFT JOIN user_animals ua ON a.id = ua.animal_id
GROUP BY a.id;