<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>
<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>

<layout:mainLayout pageTitle="个人资料" pageSubtitle="管理您的账户信息" currentPage="profile" pageDescription="更新邮箱与农场名称">
    <section class="content-section">
        <div class="section-header">
            <h2 class="section-title">资料设置</h2>
        </div>
        <c:if test="${not empty message}">
            <div class="alert success">${message}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/user/profile" method="post" class="form">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" value="${user.username}" disabled />
            </div>
            <div class="form-group">
                <label>邮箱</label>
                <input type="email" name="email" value="${user.email}" required />
            </div>
            <div class="form-group">
                <label>农场名称</label>
                <input type="text" name="farmName" value="${user.farmName}" />
            </div>
            <button type="submit" class="btn btn-primary">保存</button>
        </form>
    </section>
</layout:mainLayout>
