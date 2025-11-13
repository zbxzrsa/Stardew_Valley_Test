# 星露谷物语助手 - Stardew Valley Assistant

一个基于Java Web的星露谷物语游戏辅助工具，提供作物和动物利润计算器、农场管理、用户中心等功能。

## 🎮 项目简介

这是一个专为《星露谷物语》玩家设计的Web应用程序，帮助玩家：
- 📊 计算作物和动物的利润
- 🌾 管理农场数据
- 📈 跟踪游戏进度
- 👥 用户社区互动
- 📚 游戏信息查询

## 🚀 技术栈

### 后端技术
- **Java 8+** - 主要编程语言
- **Servlet/JSP** - Web开发框架
- **MySQL 8.0** - 数据库
- **HikariCP** - 数据库连接池
- **Maven** - 项目构建和依赖管理

### 前端技术
- **HTML5/CSS3/JavaScript** - 前端基础技术
- **Bootstrap 4** - CSS框架
- **jQuery** - JavaScript库
- **JSP/JSTL** - 服务器端模板引擎

### 开发工具
- **IntelliJ IDEA** - 集成开发环境
- **Tomcat 9.0** - Web服务器
- **MySQL Workbench** - 数据库管理工具

## 📁 项目结构

```
2025zy1/
├── src/main/java/com/stardewvalley/     # Java源代码
│   ├── beans/                           # 实体类
│   ├── dao/                            # 数据访问层
│   ├── servlet/                        # 控制器层
│   ├── filter/                         # 过滤器
│   ├── listener/                       # 监听器
│   └── util/                           # 工具类
├── src/main/webapp/                     # Web资源
│   ├── WEB-INF/views/                  # JSP视图页面
│   ├── WEB-INF/tags/                   # JSP标签
│   ├── css/                            # 样式文件
│   ├── js/                             # JavaScript文件
│   └── images/                         # 图片资源
├── src/main/resources/                  # 配置文件
└── target/                             # 编译输出目录
```

## 🎯 主要功能

### 1. 用户系统
- ✅ 用户注册/登录
- ✅ 个人资料管理
- ✅ 密码修改
- ✅ 用户统计

### 2. 计算器功能
- ✅ 作物利润计算器
  - 支持所有季节作物
  - 考虑肥料、技能等级、职业加成
  - 温室种植支持
  - 详细成本和收益分析
- ✅ 动物利润计算器
  - 支持所有动物类型
  - 考虑友谊度、快乐度
  - 设备配置（自动喂食器、加热器等）
  - 详细成本和收益分析

### 3. 农场管理
- ✅ 作物记录管理
- ✅ 动物记录管理
- ✅ 农场数据统计
- ✅ 历史记录查询

### 4. 社区功能
- ✅ 用户中心
- ✅ 在线用户统计
- ✅ 用户反馈

## 🛠️ 环境要求

### 开发环境
- Java 8 或更高版本
- Maven 3.6+
- MySQL 8.0+
- Apache Tomcat 9.0+

### 浏览器支持
- Chrome 70+
- Firefox 65+
- Safari 12+
- Edge 79+

## 🔧 安装和配置

### 1. 克隆项目
```bash
git clone [项目地址]
cd 2025zy1
```

### 2. 数据库配置

#### 创建数据库
```sql
CREATE DATABASE stardew_valley CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### 导入数据库结构
```bash
# 使用数据库脚本创建表结构
mysql -u root -p stardew_valley < database/schema.sql
```

#### 配置数据库连接
编辑 `src/main/resources/database.properties` 文件：
```properties
jdbc.url=jdbc:mysql://localhost:3306/stardew_valley?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
jdbc.username=root
jdbc.password=your_password
jdbc.driverClassName=com.mysql.cj.jdbc.Driver
```

### 3. 构建项目
```bash
# 清理并构建项目
mvn clean install

# 跳过测试（可选）
mvn clean install -DskipTests
```

### 4. 部署应用

#### 方法一：使用Maven插件
```bash
# 部署到本地Tomcat
mvn tomcat7:deploy
```

#### 方法二：手动部署
1. 构建WAR文件：
```bash
mvn clean package
```

2. 将生成的 `target/2025zy1.war` 文件复制到Tomcat的webapps目录

3. 启动Tomcat服务器

### 5. 访问应用
打开浏览器访问：http://localhost:8080/2025zy1

## 📊 数据库设计

### 主要数据表

#### 用户表 (users)
```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nickname VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    gender TINYINT,
    birthday DATE,
    location VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(255),
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    status ENUM('ACTIVE', 'INACTIVE', 'BANNED') DEFAULT 'ACTIVE',
    email_verified BOOLEAN DEFAULT FALSE,
    last_login DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### 作物表 (crops)
```sql
CREATE TABLE crops (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    season ENUM('Spring', 'Summer', 'Fall', 'Winter', 'All') NOT NULL,
    growth_time INT NOT NULL,
    seed_cost INT NOT NULL,
    sell_price INT NOT NULL,
    regrowth_time INT DEFAULT 0,
    is_greenhouse BOOLEAN DEFAULT FALSE,
    description TEXT,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### 动物表 (animals)
```sql
CREATE TABLE animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type ENUM('Coop', 'Barn', 'Special') NOT NULL,
    cost INT NOT NULL,
    daily_profit INT NOT NULL,
    happiness_increase INT DEFAULT 0,
    friendship_increase INT DEFAULT 0,
    description TEXT,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

更多表结构请参考 `database/schema.sql` 文件。

## 🔒 安全特性

### 1. 输入验证
- 所有用户输入都经过验证和清理
- SQL注入防护
- XSS攻击防护

### 2. 认证授权
- 安全的密码存储（哈希加密）
- 会话管理
- 权限控制

### 3. 数据保护
- 敏感信息加密
- HTTPS支持
- 安全头部设置

## 🧪 测试

### 单元测试
```bash
mvn test
```

### 集成测试
```bash
mvn verify
```

## 📝 开发规范

### 代码风格
- 遵循Java编码规范
- 使用有意义的变量名和方法名
- 添加必要的注释

### 提交规范
- 使用清晰的提交信息
- 每个提交对应一个功能或修复
- 定期推送到远程仓库

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add some amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 打开 Pull Request

## 🐛 问题报告

如果您发现任何问题或有功能建议，请通过以下方式联系我们：
- 提交Issue
- 发送邮件至：[项目邮箱]
- 加入我们的讨论群组

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- 感谢《星露谷物语》游戏开发者 ConcernedApe
- 感谢所有贡献者和测试者
- 感谢开源社区的支持

## 📞 联系方式

- 项目维护者：[维护者姓名]
- 邮箱：[联系邮箱]
- 项目主页：[项目主页URL]

---

**⭐ 如果这个项目对您有帮助，请给我们一个星标！**