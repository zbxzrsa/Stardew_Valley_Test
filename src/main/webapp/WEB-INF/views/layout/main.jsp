<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>星露谷物语</title>
    <link rel="stylesheet" href="${ctx}/styles/common.css">
    <link rel="stylesheet" href="${ctx}/styles/subpage.css">
    <c:choose>
        <c:when test="${not empty pageCss}">
            <link rel="stylesheet" href="${ctx}/styles/${pageCss}.css">
        </c:when>
        <c:otherwise>
            <link rel="stylesheet" href="${ctx}/styles/auth.enhancements.css">
        </c:otherwise>
    </c:choose>
    <c:if test="${not empty customCss}">
        <link rel="stylesheet" href="${ctx}/styles/${customCss}">
    </c:if>
    <link rel="icon" type="image/x-icon" href="${ctx}/images/favicon.ico">
    <link rel="apple-touch-icon" sizes="180x180" href="${ctx}/images/apple-touch-icon.png">
    <meta name="description" content="${not empty pageDescription ? pageDescription : '专业的星露谷物语游戏辅助工具，提供作物利润计算、动物利润计算、农场管理等功能'}">
    <meta name="keywords" content="星露谷物语, 计算器, 农场管理, 利润计算, 游戏攻略">
    <meta name="author" content="Stardew Valley Calculator Team">
</head>
<c:set var="bodyClassComputed">
    <c:choose>
        <c:when test="${not empty bodyClass}">${bodyClass}</c:when>
        <c:otherwise></c:otherwise>
    </c:choose>
</c:set>
<body class="${bodyClassComputed}">
    <div id="pageLoader" class="page-loader">
        <div class="loader-content">
            <div class="loader-spinner"></div>
            <p>页面加载中...</p>
        </div>
    </div>
    <c:set var="currentPage" value="${param.currentPage}" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />
    <main class="main-content ${not empty mainClass ? mainClass : ''}">
        <div class="container">
            <div class="page-content">
                <c:choose>
                    <c:when test="${not empty contentPage}">
                        <jsp:include page="${contentPage}" flush="true" />
                    </c:when>
                    <c:otherwise></c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/4.6.2/js/bootstrap.bundle.min.js"></script>
    <script src="${ctx}/js/auth.js"></script>
    <c:if test="${not empty customJs}">
        <script src="${ctx}/js/${customJs}"></script>
    </c:if>
    <script>
    window.addEventListener('load', function() {
        setTimeout(function() {
            var loader = document.getElementById('pageLoader');
            if (loader) loader.style.display = 'none';
        }, 300);
    });
    </script>
</body>
</html>
