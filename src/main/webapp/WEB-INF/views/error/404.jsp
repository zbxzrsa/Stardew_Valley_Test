<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>
<tags:mainLayout pageTitle="页面未找到" pageSubtitle="404" currentPage="home" pageDescription="请求的页面不存在或已被移动">
    <section class="features-section">
        <div class="features">
            <div class="feature-item">
                <div class="feature-icon"><i class="fas fa-exclamation-triangle"></i></div>
                <h3>页面未找到</h3>
                <p>请检查链接是否正确，或返回首页继续浏览。</p>
                <a href="${pageContext.request.contextPath}/home" class="feature-link">返回首页</a>
            </div>
        </div>
    </section>
</tags:mainLayout>
