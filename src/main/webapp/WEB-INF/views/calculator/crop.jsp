<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>
<layout:mainLayout pageTitle="作物利润计算器" pageSubtitle="计算作物种植的详细利润" currentPage="crop-calculator" pageDescription="专业的星露谷物语作物利润计算器，支持多种作物、季节、技能等级计算" breadcrumbs="[{label: '计算器', url: '${pageContext.request.contextPath}/calculator'}, {label: '作物利润计算器'}]" customJs="calculator/crop-calculator.js">
<div class="calculator-container">
    <div class="calculator-header"><h1>作物利润计算器</h1><p class="calculator-description">精确计算各种作物的种植利润，帮助您做出最优的种植决策</p></div>
    <div class="calculator-results" id="resultsSection" style="display: none;">
        <div class="results-summary">
            <div class="summary-card">
                <div class="summary-item"><span class="summary-label">总利润</span><span class="summary-value profit" id="totalProfit">0</span><span class="summary-unit">g</span></div>
                <div class="summary-item"><span class="summary-label">日均利润</span><span class="summary-value" id="dailyProfit">0</span><span class="summary-unit">g/天</span></div>
                <div class="summary-item"><span class="summary-label">投资回报率</span><span class="summary-value" id="roi">0</span><span class="summary-unit">%</span></div>
            </div>
            <div class="chart-container"><canvas id="cropProfitChart" width="480" height="220"></canvas></div>
        </div>
    </div>
</div>
</layout:mainLayout>
