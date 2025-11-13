<%@ tag language="java" pageEncoding="UTF-8"%>
<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ attribute name="pageTitle" type="java.lang.String" required="false" %>
<%@ attribute name="pageSubtitle" type="java.lang.String" required="false" %>
<%@ attribute name="currentPage" type="java.lang.String" required="false" %>
<%@ attribute name="pageDescription" type="java.lang.String" required="false" %>
<%@ attribute name="pageCss" type="java.lang.String" required="false" %>
<%@ attribute name="bodyClass" type="java.lang.String" required="false" %>
<%@ attribute name="mainClass" type="java.lang.String" required="false" %>
<%@ attribute name="customCss" type="java.lang.String" required="false" %>
<%@ attribute name="customJs" type="java.lang.String" required="false" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<fmt:setLocale value="zh_CN"/>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty pageTitle ? '星露谷物语' : pageTitle}"/></title>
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
    <meta name="description" content="${not empty pageDescription ? pageDescription : '专业的星露谷物语游戏辅助工具，提供作物利润计算、动物利润计算、农场管理等功能'}">
    <meta name="keywords" content="星露谷物语, 计算器, 农场管理, 利润计算, 游戏攻略">
    <meta name="author" content="Stardew Valley Calculator Team">
</head>
<body class="${not empty bodyClass ? bodyClass : ''}">
    <div id="pageLoader" class="page-loader" style="display:none"></div>

    <jsp:include page="/WEB-INF/views/common/header.jsp">
        <jsp:param name="currentPage" value="${currentPage}"/>
    </jsp:include>

    <main class="main-content ${not empty mainClass ? mainClass : ''}">
        <div class="container">
            <div class="page-header">
                <h1 class="page-title"><c:out value="${empty pageTitle ? '星露谷物语' : pageTitle}"/></h1>
                <c:if test="${not empty pageSubtitle}">
                    <p class="page-subtitle"><c:out value="${pageSubtitle}"/></p>
                </c:if>
            </div>
            <div class="page-content">
                <jsp:doBody />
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
        var loader = document.getElementById('pageLoader');
        if (loader) loader.style.display = 'none';
    });
    </script>
</body>
</html>
    
