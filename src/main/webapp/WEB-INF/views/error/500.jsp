<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>
<tags:mainLayout pageTitle="服务器错误" pageSubtitle="500" currentPage="home" pageDescription="服务器处理请求时发生错误">
    <section class="features-section">
        <div class="features">
            <div class="feature-item">
                <div class="feature-icon"><i class="fas fa-server"></i></div>
                <h3>发生错误</h3>
                <c:if test="${not empty message}"><p>${message}</p></c:if>
                <c:if test="${empty message}"><p>请稍后重试，或联系管理员。如果问题持续，请反馈具体操作步骤。</p></c:if>
                <a href="${pageContext.request.contextPath}/home" class="feature-link">返回首页</a>
            </div>
        </div>
    </section>
</tags:mainLayout>
