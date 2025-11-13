<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>
<layout:mainLayout pageTitle="农场管理" pageSubtitle="管理您的星露谷农场" currentPage="farm-dashboard" pageDescription="专业的农场管理系统，帮助您管理作物和动物" customJs="farm/dashboard.js">
<div class="farm-dashboard">
    <div class="dashboard-header"><h1>我的农场</h1></div>
    <div class="chart-area">
        <div class="chart-card"><h4>作物与动物数量</h4><canvas id="farmCountChart" width="400" height="200"></canvas></div>
        <div class="chart-card"><h4>计算次数趋势</h4><canvas id="calcTrendChart" width="400" height="200"></canvas></div>
    </div>
</div>
</layout:mainLayout>
