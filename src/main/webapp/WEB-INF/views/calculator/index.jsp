<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>
<tags:mainLayout pageTitle="收益计算器" pageSubtitle="选择计算类型" currentPage="calculator" pageDescription="作物与动物收益计算器入口">
    <section class="features-section">
        <div class="features">
            <div class="feature-item">
                <div class="feature-icon"><i class="fas fa-seedling"></i></div>
                <h3>作物利润计算</h3>
                <p>根据季节、肥料与灌溉评估作物收益。</p>
                <a href="${pageContext.request.contextPath}/calculator/crop" class="feature-link">进入作物计算</a>
            </div>
            <div class="feature-item">
                <div class="feature-icon"><i class="fas fa-cow"></i></div>
                <h3>动物利润计算</h3>
                <p>饲养与加工策略，计算动物相关收益。</p>
                <a href="${pageContext.request.contextPath}/calculator/animal" class="feature-link">进入动物计算</a>
            </div>
        </div>
    </section>
</tags:mainLayout>
