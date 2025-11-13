<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>
<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>

<tags:mainLayout pageTitle="游戏攻略" pageSubtitle="搜索与推荐" currentPage="wiki" pageDescription="根据关键词搜索攻略">
    <section class="content-section">
        <div class="section-header">
            <h2 class="section-title">攻略搜索</h2>
            <form action="${pageContext.request.contextPath}/guides/search" method="get" class="search-form">
                <input type="text" name="q" value="${q}" placeholder="输入关键词，如：春季、动物、社区中心" />
                <button type="submit" class="btn btn-primary">搜索</button>
            </form>
        </div>
        <div class="guide-list">
            <c:if test="${empty guides}">
                <p>未找到相关攻略。</p>
            </c:if>
            <c:forEach items="${guides}" var="g">
                <div class="guide-item">${g}</div>
            </c:forEach>
        </div>
    </section>
</tags:mainLayout>
