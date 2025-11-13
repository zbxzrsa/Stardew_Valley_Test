<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="农场管理" pageSubtitle="管理您的星露谷农场" currentPage="farm-dashboard" 
                   pageDescription="专业的农场管理系统，帮助您管理作物和动物" 
                   breadcrumbs="[{label: '农场管理'}]"
                   customJs="farm/dashboard.js">

<div class="farm-dashboard">
    <div class="dashboard-header">
        <h1>我的农场</h1>
        <div class="farm-stats">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="icon-coins"></i>
                </div>
                <div class="stat-content">
                    <span class="stat-label">金币</span>
                    <span class="stat-value">${farmStats.totalCoins}</span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="icon-seedling"></i>
                </div>
                <div class="stat-content">
                    <span class="stat-label">作物数量</span>
                    <span class="stat-value">${farmStats.totalCrops}</span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="icon-paw"></i>
                </div>
                <div class="stat-content">
                    <span class="stat-label">动物数量</span>
                    <span class="stat-value">${farmStats.totalAnimals}</span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="icon-calendar"></i>
                </div>
                <div class="stat-content">
                    <span class="stat-label">当前季节</span>
                    <span class="stat-value">${currentSeason}</span>
                </div>
            </div>
        </div>
    </div>
    
    <div class="dashboard-content">
        <div class="dashboard-section">
            <div class="section-header">
                <h2>作物管理</h2>
                <div class="section-actions">
                    <a href="${pageContext.request.contextPath}/farm/crops" class="btn btn-primary">
                        <i class="icon-plus"></i>
                        添加作物
                    </a>
                    <a href="${pageContext.request.contextPath}/farm/crops/list" class="btn btn-outline">
                        <i class="icon-list"></i>
                        查看全部
                    </a>
                </div>
            </div>
            
            <c:choose>
                <c:when test="${not empty userCrops}">
                    <div class="crops-grid">
                        <c:forEach items="${userCrops}" var="crop" varStatus="status">
                            <c:if test="${status.index < 6}">
                                <div class="crop-card">
                                    <div class="crop-image">
                                        <img src="${pageContext.request.contextPath}/images/crops/${crop.crop.imageUrl}" 
                                             alt="${crop.crop.name}" 
                                             onerror="this.src='${pageContext.request.contextPath}/images/crops/default.png'">
                                    </div>
                                    <div class="crop-info">
                                        <h4 class="crop-name">${crop.crop.name}</h4>
                                        <div class="crop-status">
                                            <span class="status-badge ${crop.status}">
                                                <c:choose>
                                                    <c:when test="${crop.status eq 'planted'}">种植中</c:when>
                                                    <c:when test="${crop.status eq 'growing'}">生长中</c:when>
                                                    <c:when test="${crop.status eq 'mature'}">成熟</c:when>
                                                    <c:when test="${crop.status eq 'harvested'}">已收获</c:when>
                                                    <c:otherwise>枯萎</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="crop-progress">
                                            <div class="progress-bar">
                                                <div class="progress-fill" style="width: ${crop.growthProgress}%"></div>
                                            </div>
                                            <span class="progress-text">${crop.growthProgress}%</span>
                                        </div>
                                        <div class="crop-actions">
                                            <c:choose>
                                                <c:when test="${crop.status eq 'mature'}">
                                                    <button class="btn btn-success btn-sm" onclick="harvestCrop(${crop.id})">
                                                        <i class="icon-harvest"></i>
                                                        收获
                                                    </button>
                                                </c:when>
                                                <c:when test="${crop.status eq 'planted' or crop.status eq 'growing'}">
                                                    <button class="btn btn-primary btn-sm" onclick="waterCrop(${crop.id})">
                                                        <i class="icon-water"></i>
                                                        浇水
                                                    </button>
                                                </c:when>
                                            </c:choose>
                                            <button class="btn btn-outline btn-sm" onclick="viewCropDetails(${crop.id})">
                                                <i class="icon-eye"></i>
                                                详情
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-icon">
                            <i class="icon-seedling"></i>
                        </div>
                        <h3>还没有种植作物</h3>
                        <p>开始种植您的第一批作物吧！</p>
                        <a href="${pageContext.request.contextPath}/farm/crops" class="btn btn-primary">
                            <i class="icon-plus"></i>
                            添加作物
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="dashboard-section">
            <div class="section-header">
                <h2>动物管理</h2>
                <div class="section-actions">
                    <a href="${pageContext.request.contextPath}/farm/animals" class="btn btn-primary">
                        <i class="icon-plus"></i>
                        添加动物
                    </a>
                    <a href="${pageContext.request.contextPath}/farm/animals/list" class="btn btn-outline">
                        <i class="icon-list"></i>
                        查看全部
                    </a>
                </div>
            </div>
            
            <c:choose>
                <c:when test="${not empty userAnimals}">
                    <div class="animals-grid">
                        <c:forEach items="${userAnimals}" var="animal" varStatus="status">
                            <c:if test="${status.index < 6}">
                                <div class="animal-card">
                                    <div class="animal-image">
                                        <img src="${pageContext.request.contextPath}/images/animals/${animal.animal.imageUrl}" 
                                             alt="${animal.animal.name}" 
                                             onerror="this.src='${pageContext.request.contextPath}/images/animals/default.png'">
                                    </div>
                                    <div class="animal-info">
                                        <h4 class="animal-name">${animal.name}</h4>
                                        <p class="animal-type">${animal.animal.name}</p>
                                        <div class="animal-status">
                                            <div class="happiness-bar">
                                                <div class="happiness-fill" style="width: ${animal.happiness}%"></div>
                                            </div>
                                            <span class="happiness-text">
                                                <c:choose>
                                                    <c:when test="${animal.happiness >= 80}">非常开心</c:when>
                                                    <c:when test="${animal.happiness >= 60}">开心</c:when>
                                                    <c:when test="${animal.happiness >= 40}">一般</c:when>
                                                    <c:when test="${animal.happiness >= 20}">不开心</c:when>
                                                    <c:otherwise>非常不开心</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="animal-stats">
                                            <div class="stat-item">
                                                <span class="stat-label">友谊:</span>
                                                <span class="stat-value">${animal.friendship}/5</span>
                                            </div>
                                            <div class="stat-item">
                                                <span class="stat-label">年龄:</span>
                                                <span class="stat-value">${animal.age}天</span>
                                            </div>
                                        </div>
                                        <div class="animal-actions">
                                            <button class="btn btn-primary btn-sm" onclick="petAnimal(${animal.id})">
                                                <i class="icon-hand-paper"></i>
                                                抚摸
                                            </button>
                                            <button class="btn btn-success btn-sm" onclick="feedAnimal(${animal.id})">
                                                <i class="icon-utensils"></i>
                                                喂食
                                            </button>
                                            <button class="btn btn-outline btn-sm" onclick="viewAnimalDetails(${animal.id})">
                                                <i class="icon-eye"></i>
                                                详情
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-icon">
                            <i class="icon-paw"></i>
                        </div>
                        <h3>还没有养殖动物</h3>
                        <p>开始养殖您的第一批动物吧！</p>
                        <a href="${pageContext.request.contextPath}/farm/animals" class="btn btn-primary">
                            <i class="icon-plus"></i>
                            添加动物
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="dashboard-section">
            <div class="section-header">
                <h2>农场统计</h2>
                <div class="section-actions">
                    <a href="${pageContext.request.contextPath}/user/statistics" class="btn btn-outline">
                        <i class="icon-chart"></i>
                        详细统计
                    </a>
                </div>
            </div>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-header">
                        <h4>作物统计</h4>
                        <i class="icon-seedling"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-row">
                            <span class="stat-label">总种植次数</span>
                            <span class="stat-value">${farmStats.totalCropPlants}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">总收获次数</span>
                            <span class="stat-value">${farmStats.totalCropHarvests}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">总利润</span>
                            <span class="stat-value">${farmStats.totalCropProfit}g</span>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-header">
                        <h4>动物统计</h4>
                        <i class="icon-paw"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-row">
                            <span class="stat-label">总购买次数</span>
                            <span class="stat-value">${farmStats.totalAnimalPurchases}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">总抚摸次数</span>
                            <span class="stat-value">${farmStats.totalAnimalPets}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">总利润</span>
                            <span class="stat-value">${farmStats.totalAnimalProfit}g</span>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-header">
                        <h4>计算统计</h4>
                        <i class="icon-calculator"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-row">
                            <span class="stat-label">作物计算次数</span>
                            <span class="stat-value">${farmStats.totalCropCalculations}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">动物计算次数</span>
                            <span class="stat-value">${farmStats.totalAnimalCalculations}</span>
                        </div>
                        <div class="stat-row">
                            <span class="stat-label">总计算次数</span>
                            <span class="stat-value">${farmStats.totalCalculations}</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="chart-area">
                <div class="chart-card">
                    <h4>作物与动物数量</h4>
                    <canvas id="farmCountChart" width="400" height="200"></canvas>
                </div>
                <div class="chart-card">
                    <h4>计算次数趋势</h4>
                    <canvas id="calcTrendChart" width="400" height="200"></canvas>
                </div>
            </div>
        </div>
        
        <div class="dashboard-section">
            <div class="section-header">
                <h2>快速操作</h2>
            </div>
            
            <div class="quick-actions">
                <a href="${pageContext.request.contextPath}/calculator/crop" class="action-card">
                    <div class="action-icon">
                        <i class="icon-calculator"></i>
                    </div>
                    <div class="action-content">
                        <h4>作物计算器</h4>
                        <p>计算作物种植利润</p>
                    </div>
                </a>
                
                <a href="${pageContext.request.contextPath}/calculator/animal" class="action-card">
                    <div class="action-icon">
                        <i class="icon-calculator"></i>
                    </div>
                    <div class="action-content">
                        <h4>动物计算器</h4>
                        <p>计算动物养殖利润</p>
                    </div>
                </a>
                
                <a href="${pageContext.request.contextPath}/user/history" class="action-card">
                    <div class="action-icon">
                        <i class="icon-history"></i>
                    </div>
                    <div class="action-content">
                        <h4>计算历史</h4>
                        <p>查看历史计算记录</p>
                    </div>
                </a>
                
                <a href="${pageContext.request.contextPath}/user/statistics" class="action-card">
                    <div class="action-icon">
                        <i class="icon-chart"></i>
                    </div>
                    <div class="action-content">
                        <h4>数据统计</h4>
                        <p>查看详细统计数据</p>
                    </div>
                </a>
            </div>
        </div>
    </div>
</div>

</layout:mainLayout>
