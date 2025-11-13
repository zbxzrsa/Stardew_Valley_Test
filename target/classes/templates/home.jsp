<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>

<tags:mainLayout pageTitle="首页" pageSubtitle="专业的星露谷物语游戏辅助工具" currentPage="home">
    
    <!-- 首页横幅 -->
    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title">星露谷物语计算器</h1>
            <p class="hero-description">
                专业的游戏辅助工具，帮助您计算作物利润、管理农场、优化资源配置，
                让您的农场经营更加高效！
            </p>
            <div class="hero-actions">
                <c:choose>
                    <c:when test="${isLoggedIn}">
                        <a href="${ctx}/account/bind-save" class="btn btn-primary btn-large">
                            <i class="icon-link"></i>立即开始
                        </a>
                        <a href="${ctx}/forum" class="btn btn-outline btn-large">
                            <i class="icon-info"></i>了解更多
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${ctx}/register" class="btn btn-primary btn-large">
                            <i class="icon-user-plus"></i>立即注册
                        </a>
                        <a href="${ctx}/login" class="btn btn-outline btn-large">
                            <i class="icon-login"></i>用户登录
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        <div class="hero-image">
            <img src="${ctx}/images/hero-farm.png" alt="农场图片" class="hero-img">
        </div>
    </section>
    
    <!-- 功能特色 -->
    <section class="features-section">
        <div class="section-header">
            <h2 class="section-title">功能特色</h2>
            <p class="section-description">全面的游戏辅助功能，助您成为农场经营大师</p>
        </div>
        
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="icon-seedling"></i>
                </div>
                <h3 class="feature-title">作物利润计算</h3>
                <p class="feature-description">
                    精确计算各种作物的种植利润，考虑季节、肥料、产量等因素，
                    帮您选择最有价值的作物。
                </p>
                <a href="${ctx}/calculator/crop" class="feature-link">立即使用</a>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="icon-cow"></i>
                </div>
                <h3 class="feature-title">动物利润计算</h3>
                <p class="feature-description">
                    计算各种动物的养殖利润，包括饲料成本、产品价值、
                    心情影响等因素，优化您的畜牧业。
                </p>
                <a href="${ctx}/calculator/animal" class="feature-link">立即使用</a>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="icon-barn"></i>
                </div>
                <h3 class="feature-title">农场管理系统</h3>
                <p class="feature-description">
                    记录和管理您的农场作物和动物，跟踪生长进度、
                    收获时间，让您的农场经营井井有条。
                </p>
                <a href="${ctx}/farm/dashboard" class="feature-link">进入农场</a>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="icon-chart-line"></i>
                </div>
                <h3 class="feature-title">数据统计</h3>
                <p class="feature-description">
                    详细的数据统计和分析，了解您的农场经营状况，
                    发现潜在的优化空间和盈利机会。
                </p>
                <c:choose>
                    <c:when test="${isLoggedIn}">
                        <a href="${ctx}/user/statistics" class="feature-link">查看统计</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${ctx}/register" class="feature-link">注册体验</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>
    
    <!-- 统计信息 -->
    <section class="stats-section">
        <div class="section-header">
            <h2 class="section-title">网站统计</h2>
            <p class="section-description">实时数据展示</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number" id="totalUsers">${siteStats.totalUsers}</div>
                <div class="stat-label">注册用户</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="totalCalculations">${siteStats.totalCalculations}</div>
                <div class="stat-label">计算次数</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="totalCrops">${siteStats.totalCrops}</div>
                <div class="stat-label">作物记录</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="totalAnimals">${siteStats.totalAnimals}</div>
                <div class="stat-label">动物记录</div>
            </div>
        </div>
    </section>
    
    <!-- 最新动态 -->
    <section class="updates-section">
        <div class="section-header">
            <h2 class="section-title">最新动态</h2>
            <p class="section-description">网站更新和游戏资讯</p>
        </div>
        
        <div class="updates-grid">
            <div class="update-card">
                <div class="update-date">2024-01-15</div>
                <h3 class="update-title">新增动物利润计算器</h3>
                <p class="update-description">
                    全新的动物利润计算功能上线，支持所有动物的利润计算和成本分析。
                </p>
                <span class="update-tag">新功能</span>
            </div>
            
            <div class="update-card">
                <div class="update-date">2024-01-10</div>
                <h3 class="update-title">农场管理系统升级</h3>
                <p class="update-description">
                    农场管理系统新增批量操作功能，让农场管理更加便捷高效。
                </p>
                <span class="update-tag">改进</span>
            </div>
            
            <div class="update-card">
                <div class="update-date">2024-01-05</div>
                <h3 class="update-title">移动端界面优化</h3>
                <p class="update-description">
                    全面优化移动端界面，提供更好的手机和平板使用体验。
                </p>
                <span class="update-tag">优化</span>
            </div>
        </div>
    </section>
    
    <!-- 用户反馈 -->
    <section class="feedback-section">
        <div class="section-header">
            <h2 class="section-title">用户反馈</h2>
            <p class="section-description">听听其他玩家的使用体验</p>
        </div>
        
        <div class="feedback-carousel" id="feedbackCarousel">
            <div class="feedback-card active">
                <div class="feedback-content">
                    <p>"这个计算器真的太棒了！帮助我优化了农场布局，利润提升了很多。"</p>
                </div>
                <div class="feedback-author">
                    <img src="${ctx}/images/avatar/user1.png" alt="用户头像" class="author-avatar">
                    <div class="author-info">
                        <div class="author-name">农场主小明</div>
                        <div class="author-level">资深玩家</div>
                    </div>
                </div>
            </div>
            
            <div class="feedback-card">
                <div class="feedback-content">
                    <p>"数据统计功能让我清楚地了解农场经营状况，非常实用的工具！"</p>
                </div>
                <div class="feedback-author">
                    <img src="${ctx}/images/avatar/user2.png" alt="用户头像" class="author-avatar">
                    <div class="author-info">
                        <div class="author-name">绿野仙踪</div>
                        <div class="author-level">中级玩家</div>
                    </div>
                </div>
            </div>
            
            <div class="feedback-card">
                <div class="feedback-content">
                    <p>"界面设计很美观，操作简单直观，新手也能快速上手。"</p>
                </div>
                <div class="feedback-author">
                    <img src="${ctx}/images/avatar/user3.png" alt="用户头像" class="author-avatar">
                    <div class="author-info">
                        <div class="author-name">田园梦想家</div>
                        <div class="author-level">初级玩家</div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="feedback-controls">
            <button class="feedback-btn" id="prevFeedback">‹</button>
            <div class="feedback-indicators" id="feedbackIndicators"></div>
            <button class="feedback-btn" id="nextFeedback">›</button>
        </div>
    </section>
    
</tags:mainLayout>

<script>
// 用户反馈轮播
document.addEventListener('DOMContentLoaded', function() {
    const feedbackCards = document.querySelectorAll('.feedback-card');
    const prevBtn = document.getElementById('prevFeedback');
    const nextBtn = document.getElementById('nextFeedback');
    const indicatorsContainer = document.getElementById('feedbackIndicators');
    let currentIndex = 0;
    
    // 创建指示器
    feedbackCards.forEach((_, index) => {
        const indicator = document.createElement('div');
        indicator.className = 'indicator' + (index === 0 ? ' active' : '');
        indicator.addEventListener('click', () => showFeedback(index));
        indicatorsContainer.appendChild(indicator);
    });
    
    const indicators = document.querySelectorAll('.indicator');
    
    function showFeedback(index) {
        feedbackCards[currentIndex].classList.remove('active');
        indicators[currentIndex].classList.remove('active');
        
        currentIndex = index;
        
        feedbackCards[currentIndex].classList.add('active');
        indicators[currentIndex].classList.add('active');
    }
    
    function nextFeedback() {
        const nextIndex = (currentIndex + 1) % feedbackCards.length;
        showFeedback(nextIndex);
    }
    
    function prevFeedback() {
        const prevIndex = (currentIndex - 1 + feedbackCards.length) % feedbackCards.length;
        showFeedback(prevIndex);
    }
    
    prevBtn.addEventListener('click', prevFeedback);
    nextBtn.addEventListener('click', nextFeedback);
    
    // 自动轮播
    setInterval(nextFeedback, 5000);
});

// 统计数字动画
function animateNumbers() {
    const statNumbers = document.querySelectorAll('.stat-number');
    statNumbers.forEach(element => {
        const target = parseInt(element.textContent);
        let current = 0;
        const increment = target / 50;
        const timer = setInterval(() => {
            current += increment;
            if (current >= target) {
                element.textContent = target;
                clearInterval(timer);
            } else {
                element.textContent = Math.floor(current);
            }
        }, 30);
    });
}

// 页面加载完成后启动数字动画
document.addEventListener('DOMContentLoaded', function() {
    setTimeout(animateNumbers, 500);
});
</script>