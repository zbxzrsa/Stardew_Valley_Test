-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    level INT DEFAULT 1,
    experience INT DEFAULT 0,
    coins DECIMAL(10, 2) DEFAULT 0.00,
    farm_name VARCHAR(255),
    role VARCHAR(50) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    deleted BOOLEAN DEFAULT FALSE
);

-- 农作物表
CREATE TABLE IF NOT EXISTS crops (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    seed_price DECIMAL(10, 2),
    sell_price DECIMAL(10, 2),
    growth_days INT,
    season VARCHAR(50),
    type VARCHAR(50),
    quality VARCHAR(50),
    regrowth_days INT,
    fertilizer_effect DECIMAL(5, 2),
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted BOOLEAN DEFAULT FALSE
);

-- 动物表
CREATE TABLE IF NOT EXISTS animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    type VARCHAR(100),
    category VARCHAR(100),
    purchase_price DECIMAL(10, 2),
    product_name VARCHAR(255),
    product_price DECIMAL(10, 2),
    base_happiness INT,
    housing_type VARCHAR(100),
    feeding_requirements TEXT,
    happiness_factors TEXT,
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted BOOLEAN DEFAULT FALSE
);

-- 计算器结果表
CREATE TABLE IF NOT EXISTS calculators (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    calculator_type VARCHAR(100),
    item_name VARCHAR(255),
    item_type VARCHAR(100),
    amount INT,
    total_cost DECIMAL(10, 2),
    total_income DECIMAL(10, 2),
    net_profit DECIMAL(10, 2),
    profit_rate DECIMAL(5, 4),
    calculation_details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted BOOLEAN DEFAULT FALSE
);

-- 用户存档绑定表
CREATE TABLE IF NOT EXISTS user_bindings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    steam_id VARCHAR(100),
    save_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted BOOLEAN DEFAULT FALSE
);
