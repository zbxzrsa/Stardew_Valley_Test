# 星露谷物语助手 - 开发指南

## 📋 目录

1. [开发环境设置](#开发环境设置)
2. [项目结构说明](#项目结构说明)
3. [编码规范](#编码规范)
4. [开发流程](#开发流程)
5. [测试指南](#测试指南)
6. [部署指南](#部署指南)
7. [常见问题](#常见问题)

## 开发环境设置

### 必需软件

1. **Java Development Kit (JDK) 8+**
   - 下载地址：https://www.oracle.com/java/technologies/javase-downloads.html
   - 验证安装：`java -version`

2. **Apache Maven 3.6+**
   - 下载地址：https://maven.apache.org/download.cgi
   - 验证安装：`mvn -version`

3. **MySQL 8.0+**
   - 下载地址：https://dev.mysql.com/downloads/mysql/
   - 验证安装：`mysql --version`

4. **Apache Tomcat 9.0+**
   - 下载地址：https://tomcat.apache.org/download-90.cgi
   - 配置端口：8080（默认）

5. **IntelliJ IDEA** (推荐)
   - 下载地址：https://www.jetbrains.com/idea/download/
   - 建议使用Ultimate版本以获得更好的Web开发支持

### 可选工具

- **MySQL Workbench** - 数据库管理
- **Postman** - API测试
- **Chrome DevTools** - 前端调试
- **Git** - 版本控制

### 环境配置步骤

1. **克隆项目**
   ```bash
   git clone [项目地址]
   cd 2025zy1
   ```

2. **配置数据库**
   ```bash
   # 登录MySQL
   mysql -u root -p
   
   # 创建数据库
   CREATE DATABASE stardew_valley CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   
   # 退出MySQL
   exit
   
   # 导入数据库结构
   mysql -u root -p stardew_valley < database/schema.sql
   ```

3. **配置数据库连接**
   编辑 `src/main/resources/database.properties`：
   ```properties
   jdbc.url=jdbc:mysql://localhost:3306/stardew_valley?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
   jdbc.username=root
   jdbc.password=your_password
   jdbc.driverClassName=com.mysql.cj.jdbc.Driver
   ```

4. **配置Tomcat服务器**
   - 在IntelliJ IDEA中添加Tomcat服务器
   - 设置部署工件为 `2025zy1:war exploded`
   - 配置上下文路径为 `/2025zy1`

5. **运行项目**
   - 在IDEA中点击运行按钮
   - 访问：http://localhost:8080/2025zy1

## 项目结构说明

### Java源代码结构

```
src/main/java/com/stardewvalley/
├── beans/              # 实体类（POJO）
│   ├── User.java       # 用户实体
│   ├── Crop.java       # 作物实体
│   └── Animal.java     # 动物实体
├── dao/                # 数据访问层（DAO）
│   ├── UserDAO.java    # 用户数据访问
│   ├── CropDAO.java    # 作物数据访问
│   └── AnimalDAO.java  # 动物数据访问
├── servlet/            # 控制器层（Servlet）
│   ├── BaseServlet.java        # 基础Servlet
│   ├── HomeServlet.java        # 首页控制器
│   ├── UserServlet.java        # 用户控制器
│   ├── LoginServlet.java       # 登录控制器
│   └── CropCalculatorServlet.java  # 作物计算器控制器
├── filter/             # 过滤器
│   ├── AuthenticationFilter.java   # 认证过滤器
│   ├── CharacterEncodingFilter.java # 字符编码过滤器
│   └── SecurityFilter.java       # 安全过滤器
├── listener/           # 监听器
│   ├── ContextListener.java      # 上下文监听器
│   └── SessionListener.java      # 会话监听器
└── util/               # 工具类
    ├── DatabaseConnection.java     # 数据库连接工具
    ├── PasswordUtil.java          # 密码工具
    └── ValidationUtil.java        # 验证工具
```

### Web资源结构

```
src/main/webapp/
├── WEB-INF/
│   ├── views/          # JSP视图文件
│   │   ├── home.jsp    # 首页
│   │   ├── login.jsp   # 登录页面
│   │   └── user/       # 用户相关页面
│   ├── tags/           # 自定义JSP标签
│   │   └── mainLayout.tag  # 主布局标签
│   └── web.xml         # Web应用配置
├── css/                # 样式文件
│   ├── common.css      # 通用样式
│   ├── header.css      # 头部样式
│   └── footer.css      # 底部样式
├── js/                 # JavaScript文件
│   ├── common.js       # 通用脚本
│   └── calculator.js   # 计算器脚本
└── images/             # 图片资源
```

### 配置文件结构

```
src/main/resources/
├── database.properties     # 数据库配置
├── log4j.properties      # 日志配置
└── messages.properties     # 国际化消息
```

## 编码规范

### Java编码规范

1. **命名规范**
   - 类名：使用大驼峰命名法（如：`UserService`）
   - 方法名：使用小驼峰命名法（如：`getUserById`）
   - 变量名：使用小驼峰命名法（如：`userName`）
   - 常量名：使用全大写和下划线（如：`MAX_LOGIN_ATTEMPTS`）

2. **代码格式**
   - 使用4个空格缩进（不使用Tab）
   - 每行最大长度120字符
   - 方法长度不超过50行
   - 类长度不超过500行

3. **注释规范**
   - 类注释：说明类的用途和作者
   - 方法注释：说明方法功能、参数和返回值
   - 重要代码块：添加解释性注释

   ```java
   /**
    * 用户服务类
    * 处理用户相关的业务逻辑
    * @author 开发者姓名
    * @since 2024-01-01
    */
   public class UserService {
       
       /**
        * 根据ID获取用户信息
        * @param userId 用户ID
        * @return 用户对象，如果未找到返回null
        * @throws IllegalArgumentException 如果用户ID无效
        */
       public User getUserById(int userId) {
           // 参数验证
           if (userId <= 0) {
               throw new IllegalArgumentException("用户ID必须大于0");
           }
           
           // 业务逻辑
           return userDAO.findById(userId);
       }
   }
   ```

4. **异常处理**
   - 不要捕获异常后不做处理
   - 使用合适的异常类型
   - 记录异常日志

   ```java
   try {
       // 可能抛出异常的代码
       userService.createUser(user);
   } catch (SQLException e) {
       // 记录日志
       logger.error("创建用户失败：" + user.getUsername(), e);
       // 抛出业务异常
       throw new ServiceException("用户创建失败，请稍后重试", e);
   }
   ```

### JSP编码规范

1. **JSP结构**
   - 使用标签库（JSTL）而不是Java代码
   - 分离业务逻辑和展示逻辑
   - 使用自定义标签封装复杂逻辑

2. **HTML规范**
   - 使用语义化HTML标签
   - 添加必要的alt属性
   - 遵循W3C标准

3. **CSS规范**
   - 使用BEM命名规范
   - 避免使用内联样式
   - 压缩CSS文件

4. **JavaScript规范**
   - 使用严格模式（'use strict'）
   - 避免全局变量
   - 使用ES6+语法

### 数据库规范

1. **表设计**
   - 使用InnoDB引擎
   - 添加必要的索引
   - 使用合适的数据类型

2. **命名规范**
   - 表名：使用小写和下划线（如：`user_crops`）
   - 字段名：使用小写和下划线（如：`user_id`）
   - 索引名：使用`idx_`前缀（如：`idx_user_id`）

3. **SQL规范**
   - 使用参数化查询
   - 避免SELECT *
   - 添加必要的注释

## 开发流程

### 1. 需求分析
- 理解功能需求
- 分析技术可行性
- 评估开发工作量

### 2. 设计阶段
- 设计数据库结构
- 设计API接口
- 设计页面布局

### 3. 编码阶段
- 遵循编码规范
- 编写单元测试
- 添加必要注释

### 4. 测试阶段
- 单元测试
- 集成测试
- 用户验收测试

### 5. 部署阶段
- 准备部署环境
- 配置服务器
- 部署应用程序

### Git工作流

1. **分支策略**
   - `main`：主分支，稳定版本
   - `develop`：开发分支，集成测试
   - `feature/*`：功能分支，新功能开发
   - `hotfix/*`：热修复分支，紧急修复

2. **提交规范**
   ```bash
   # 功能开发
   git checkout -b feature/user-profile
   
   # 提交信息格式
   git commit -m "feat: 添加用户资料编辑功能"
   
   # 推送分支
   git push origin feature/user-profile
   
   # 创建Pull Request
   ```

3. **提交信息格式**
   - `feat:` 新功能
   - `fix:` 修复bug
   - `docs:` 文档更新
   - `style:` 代码格式
   - `refactor:` 代码重构
   - `test:` 测试相关
   - `chore:` 构建过程或辅助工具的变动

## 测试指南

### 单元测试

1. **测试框架**
   - JUnit 5
   - Mockito
   - AssertJ

2. **测试示例**
   ```java
   @Test
   @DisplayName("应该成功创建用户")
   void shouldCreateUserSuccessfully() {
       // 准备测试数据
       User user = new User();
       user.setUsername("testuser");
       user.setPassword("password123");
       user.setEmail("test@example.com");
       
       // 执行测试
       User createdUser = userService.createUser(user);
       
       // 验证结果
       assertThat(createdUser).isNotNull();
       assertThat(createdUser.getId()).isPositive();
       assertThat(createdUser.getUsername()).isEqualTo("testuser");
   }
   ```

3. **测试覆盖率**
   - 目标：80%以上
   - 关键业务逻辑：100%
   - 使用JaCoCo生成覆盖率报告

### 集成测试

1. **测试数据库**
   - 使用H2内存数据库
   - 测试数据隔离
   - 事务回滚

2. **测试Servlet**
   - 使用MockMvc
   - 模拟HTTP请求
   - 验证响应结果

### 前端测试

1. **JavaScript测试**
   - 使用Jest
   - 测试工具函数
   - 测试DOM操作

2. **浏览器兼容性测试**
   - Chrome
   - Firefox
   - Safari
   - Edge

## 部署指南

### 开发环境部署

1. **本地部署**
   ```bash
   # 构建项目
   mvn clean install
   
   # 部署到Tomcat
   cp target/2025zy1.war $TOMCAT_HOME/webapps/
   
   # 启动Tomcat
   $TOMCAT_HOME/bin/startup.sh
   ```

2. **IDEA部署**
   - 配置Tomcat服务器
   - 设置运行配置
   - 点击运行按钮

### 生产环境部署

1. **服务器准备**
   - Linux服务器
   - Java 8+环境
   - MySQL 8.0+
   - Nginx（可选）

2. **部署步骤**
   ```bash
   # 1. 构建生产版本
   mvn clean package -P production
   
   # 2. 上传WAR文件
   scp target/2025zy1.war user@server:/opt/tomcat/webapps/
   
   # 3. 重启Tomcat
   ssh user@server
   cd /opt/tomcat/bin
   ./shutdown.sh
   ./startup.sh
   ```

3. **Nginx配置**
   ```nginx
   server {
       listen 80;
       server_name stardew-assistant.com;
       
       location / {
           proxy_pass http://localhost:8080/2025zy1/;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
           proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
       }
   }
   ```

### Docker部署（可选）

1. **Dockerfile**
   ```dockerfile
   FROM tomcat:9.0-jdk8-openjdk
   
   # 复制WAR文件
   COPY target/2025zy1.war /usr/local/tomcat/webapps/
   
   # 暴露端口
   EXPOSE 8080
   
   # 启动命令
   CMD ["catalina.sh", "run"]
   ```

2. **docker-compose.yml**
   ```yaml
   version: '3.8'
   services:
     mysql:
       image: mysql:8.0
       environment:
         MYSQL_ROOT_PASSWORD: root_password
         MYSQL_DATABASE: stardew_valley
       ports:
         - "3306:3306"
       volumes:
         - mysql_data:/var/lib/mysql
     
     app:
       build: .
       ports:
         - "8080:8080"
       depends_on:
         - mysql
       environment:
         - JDBC_URL=jdbc:mysql://mysql:3306/stardew_valley
   
   volumes:
     mysql_data:
   ```

## 常见问题

### 1. 数据库连接问题

**问题**：无法连接到MySQL数据库

**解决方案**：
```bash
# 检查MySQL服务状态
sudo systemctl status mysql

# 检查端口是否开放
netstat -an | grep 3306

# 检查用户权限
mysql -u root -p
GRANT ALL PRIVILEGES ON stardew_valley.* TO 'root'@'localhost';
FLUSH PRIVILEGES;
```

### 2. 中文乱码问题

**问题**：页面显示中文乱码

**解决方案**：
- 确保数据库使用utf8mb4字符集
- 配置Tomcat URI编码：
  ```xml
  <Connector port="8080" URIEncoding="UTF-8" ... />
  ```
- 设置JSP页面编码：
  ```jsp
  <%@ page contentType="text/html;charset=UTF-8" language="java" %>
  ```

### 3. 内存不足问题

**问题**：Tomcat启动时报内存不足

**解决方案**：
```bash
# 设置JVM内存参数
export CATALINA_OPTS="-Xms512m -Xmx1024m -XX:MaxPermSize=256m"
```

### 4. 依赖冲突问题

**问题**：Maven构建时报依赖冲突

**解决方案**：
```bash
# 查看依赖树
mvn dependency:tree

# 排除冲突依赖
<dependency>
    <groupId>com.example</groupId>
    <artifactId>example-artifact</artifactId>
    <version>1.0.0</version>
    <exclusions>
        <exclusion>
            <groupId>conflicting.group</groupId>
            <artifactId>conflicting-artifact</artifactId>
        </exclusion>
    </exclusions>
</dependency>
```

### 5. 性能优化建议

1. **数据库优化**
   - 添加合适的索引
   - 使用连接池
   - 优化SQL查询

2. **缓存策略**
   - 使用Redis缓存热点数据
   - 实现页面缓存
   - 使用浏览器缓存

3. **前端优化**
   - 压缩CSS和JavaScript文件
   - 使用CDN
   - 图片优化

## 📞 技术支持

如遇到问题，请通过以下方式联系：

- **邮箱**：developer@stardew-assistant.com
- **QQ群**：123456789
- **微信群**：扫描二维码加入
- **Issues**：在GitHub提交Issue

## 📚 相关文档

- [用户使用手册](USER_MANUAL.md)
- [API文档](API_DOCUMENTATION.md)
- [数据库设计文档](DATABASE_DESIGN.md)
- [部署指南](DEPLOYMENT_GUIDE.md)

---

**Happy Coding! 🚀**