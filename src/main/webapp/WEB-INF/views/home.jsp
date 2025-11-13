<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>

<tags:mainLayout pageTitle="首页" pageSubtitle="专业的星露谷物语游戏辅助工具" currentPage="home">
    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title">星露谷物语计算器</h1>
            <p class="hero-description">专业的游戏辅助工具，帮助您计算作物利润、管理农场、优化资源配置， 让您的农场经营更加高效！</p>
            <div class="hero-actions">
                <c:choose>
                    <c:when test="${isLoggedIn}">
                        <a href="${ctx}/account/bind-save" class="btn btn-primary btn-large"><i class="icon-link"></i>立即开始</a>
                        <a href="${ctx}/forum" class="btn btn-outline btn-large"><i class="icon-info"></i>了解更多</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${ctx}/register" class="btn btn-primary btn-large"><i class="icon-user-plus"></i>立即注册</a>
                        <a href="${ctx}/login" class="btn btn-outline btn-large"><i class="icon-login"></i>用户登录</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        <div class="hero-image">
            <img src="${ctx}/images/hero-farm.png" alt="农场图片" class="hero-img">
        </div>
    </section>
    <section class="stats-section">
        <div class="section-header">
            <h2 class="section-title">网站统计</h2>
            <p class="section-description">实时数据展示</p>
        </div>
        <div class="stats-grid">
            <div class="stat-card"><div class="stat-number" id="totalUsers">${siteStats.totalUsers}</div><div class="stat-label">注册用户</div></div>
            <div class="stat-card"><div class="stat-number" id="totalCalculations">${siteStats.totalCalculations}</div><div class="stat-label">计算次数</div></div>
            <div class="stat-card"><div class="stat-number" id="totalCrops">${siteStats.totalCrops}</div><div class="stat-label">作物记录</div></div>
            <div class="stat-card"><div class="stat-number" id="totalAnimals">${siteStats.totalAnimals}</div><div class="stat-label">动物记录</div></div>
        </div>
    </section>
</tags:mainLayout>
