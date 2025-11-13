<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>
<layout:mainLayout pageTitle="动物利润计算器" pageSubtitle="计算动物养殖的详细利润" currentPage="animal-calculator" pageDescription="专业的星露谷物语动物利润计算器，支持多种动物、住房类型、心情状态计算" breadcrumbs="[{label: '计算器', url: '${pageContext.request.contextPath}/calculator'}, {label: '动物利润计算器'}]" customJs="calculator/animal-calculator.js">
<div class="calculator-container">
    <!-- 省略：与模板内容一致 -->
    <div class="calculator-header"><h1>动物利润计算器</h1><p class="calculator-description">精确计算各种动物的养殖利润，帮助您做出最优的养殖决策</p></div>
    <!-- 为简洁保留关键结果块与图表容器 -->
    <div class="calculator-results" id="resultsSection" style="display: none;">
        <div class="results-summary">
            <div class="summary-card">
                <div class="summary-item"><span class="summary-label">总利润</span><span class="summary-value profit" id="totalProfit">0</span><span class="summary-unit">g</span></div>
                <div class="summary-item"><span class="summary-label">日均利润</span><span class="summary-value" id="dailyProfit">0</span><span class="summary-unit">g/天</span></div>
                <div class="summary-item"><span class="summary-label">投资回报率</span><span class="summary-value" id="roi">0</span><span class="summary-unit">%</span></div>
            </div>
            <div class="chart-container"><canvas id="animalProfitChart" width="480" height="220"></canvas></div>
        </div>
    </div>
</div>
</layout:mainLayout>
