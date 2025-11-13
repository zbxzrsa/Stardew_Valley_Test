<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib uri="http://jakarta.ee/taglibs/functions" prefix="fn" %>

<%-- 设置基础路径 --%>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="basePath" value="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/"/>

<%-- 常用函数 --%>
<c:set var="currentUser" value="${sessionScope.user}"/>
<c:set var="isLoggedIn" value="${not empty currentUser}"/>
<c:set var="isAdmin" value="${currentUser.role eq 'admin'}"/>

<%-- 格式化函数 --%>
<fmt:setLocale value="zh_CN"/>
<fmt:setBundle basename="messages" var="msg"/>

<%-- 常用变量 --%>
<c:set var="now" value="<%= new java.util.Date() %>"/>
<c:set var="ctxPath" value="${pageContext.request.contextPath}"/>

<%-- 页面元信息 --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="星露谷物语计算器 - 农场管理与利润计算系统">
<meta name="keywords" content="星露谷物语, 计算器, 农场管理, 利润计算">
<meta name="author" content="Stardew Valley Calculator Team">

<%-- 防止缓存 --%>
<meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
<meta http-equiv="Pragma" content="no-cache">
<meta http-equiv="Expires" content="0">