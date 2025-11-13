<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>
<layout:mainLayout pageTitle="数据统计" pageSubtitle="个人统计概览" currentPage="user-statistics" pageDescription="查看您的计算次数与收益统计">
    <section class="stats-section">
        <div class="section-header">
            <h2 class="section-title">我的统计</h2>
            <p class="section-description">最近计算与收益概览</p>
        </div>
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">${userStats.calcCount}</div>
                <div class="stat-label">计算次数</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <fmt:formatNumber value="${userStats.totalProfit}" pattern="#,#00"/>
                </div>
                <div class="stat-label">累计收益 (g)</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <fmt:formatNumber value="${userStats.avgProfitRate}" type="percent"/>
                </div>
                <div class="stat-label">平均收益率</div>
            </div>
        </div>
        <div class="section-header" style="margin-top:2rem">
            <h3 class="section-title">高收益组合 TOP5</h3>
        </div>
        <div class="features">
            <c:forEach items="${userStats.topItems}" var="it">
                <div class="feature-item">
                    <div class="feature-icon"><i class="fas fa-leaf"></i></div>
                    <h3>${it.itemName}</h3>
                    <p>利润：<fmt:formatNumber value="${it.profit}" pattern="#,#00"/> g</p>
                </div>
            </c:forEach>
            <c:if test="${empty userStats.topItems}">
                <div class="feature-item">
                    <div class="feature-icon"><i class="fas fa-info-circle"></i></div>
                    <h3>暂无数据</h3>
                    <p>完成一次收益计算后，将在此展示您的最佳组合。</p>
                </div>
            </c:if>
        </div>
    </section>
</layout:mainLayout>
