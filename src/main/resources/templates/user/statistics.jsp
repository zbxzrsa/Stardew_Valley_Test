<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="数据统计" pageSubtitle="您的农场经营数据概览" currentPage="home" pageDescription="查看您的计算次数、总利润与平均利润率">

<section class="stats-section">
    <div class="section-header">
        <h2 class="section-title">我的统计</h2>
        <p class="section-description">基于您保存的计算结果生成</p>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-number">${userStats.calcCount}</div>
            <div class="stat-label">计算次数</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">${userStats.totalProfit}</div>
            <div class="stat-label">累计净利润</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">${userStats.avgProfitRate}</div>
            <div class="stat-label">平均利润率</div>
        </div>
    </div>
</section>

<section class="updates-section">
    <div class="section-header">
        <h2 class="section-title">最盈利项目</h2>
        <p class="section-description">您计算过的前5项（净利润排序）</p>
    </div>

    <div class="updates-grid">
        <c:forEach items="${userStats.topItems}" var="item">
            <div class="update-card">
                <div class="update-date">${item.createdAt}</div>
                <h3 class="update-title">${item.itemName}</h3>
                <p class="update-description">
                    类型：${item.calculatorType}，净利润：${item.netProfit}，利润率：${item.profitRate}%
                </p>
                <span class="update-tag">${item.itemType}</span>
            </div>
        </c:forEach>
    </div>
</section>

</layout:mainLayout>

