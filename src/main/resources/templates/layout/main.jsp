<%@ include file="/templates/common/taglibs.jsp" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>星露谷物语</title>
    
    <!-- CSS -->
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
    
    <!-- 页面特定CSS -->
    <c:if test="${not empty customCss}">
        <link rel="stylesheet" href="${ctx}/styles/${customCss}">
    </c:if>
    
    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="${ctx}/images/favicon.ico">
    <link rel="apple-touch-icon" sizes="180x180" href="${ctx}/images/apple-touch-icon.png">
    
    <!-- SEO Meta Tags -->
    <c:set var="pageDesc">
        <c:choose>
            <c:when test="${not empty pageDescription}">${pageDescription}</c:when>
            <c:otherwise>专业的星露谷物语游戏辅助工具，提供作物利润计算、动物利润计算、农场管理等功能</c:otherwise>
        </c:choose>
    </c:set>
    <meta name="description" content="${pageDesc}">
    <meta name="keywords" content="星露谷物语, 计算器, 农场管理, 利润计算, 游戏攻略">
    <meta name="author" content="Stardew Valley Calculator Team">
    
    <!-- Open Graph Meta Tags -->
    <meta property="og:title" content="星露谷物语">
    <c:set var="ogDesc">
        <c:choose>
            <c:when test="${not empty pageDescription}">${pageDescription}</c:when>
            <c:otherwise>专业的星露谷物语游戏辅助工具</c:otherwise>
        </c:choose>
    </c:set>
    <meta property="og:description" content="${ogDesc}">
    <meta property="og:type" content="website">
    <meta property="og:url" content="${basePath}${pageContext.request.servletPath}">
    <meta property="og:image" content="${ctx}/images/og-image.png">
    
    <!-- Twitter Card Meta Tags -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="星露谷物语">
    
    <!-- 主题样式优化 -->
    <link rel="stylesheet" href="${ctx}/styles/auth.css">
    <c:set var="twDesc">
        <c:choose>
            <c:when test="${not empty pageDescription}">${pageDescription}</c:when>
            <c:otherwise>专业的星露谷物语游戏辅助工具</c:otherwise>
        </c:choose>
    </c:set>
    <meta name="twitter:description" content="${twDesc}">
    <meta name="twitter:image" content="${ctx}/images/twitter-image.png">
    
    <!-- Additional Head Content -->
    <c:if test="${not empty headContent}">
        ${headContent}
    </c:if>
</head>

<c:set var="bodyClassComputed">
    <c:choose>
        <c:when test="${not empty bodyClass}">${bodyClass}</c:when>
        <c:otherwise></c:otherwise>
    </c:choose>
</c:set>
<body class="${bodyClassComputed}">
    <!-- 页面加载动画 -->
    <div id="pageLoader" class="page-loader">
        <div class="loader-content">
            <div class="loader-spinner"></div>
            <p>页面加载中...</p>
        </div>
    </div>
    
    <!-- 头部导航 -->
    <c:set var="currentPage" value="${param.currentPage}" scope="request"/>
    <jsp:include page="/templates/common/header.jsp" />
    
    <!-- 主要内容区域 -->
    <c:set var="mainClassComputed">
        <c:choose>
            <c:when test="${not empty mainClass}">${mainClass}</c:when>
            <c:otherwise></c:otherwise>
        </c:choose>
    </c:set>
    <main class="main-content ${mainClassComputed}">
        <div class="container">
            <!-- 面包屑导航 -->
            <c:if test="${not empty breadcrumbs}">
                <nav class="breadcrumb" aria-label="面包屑导航">
                    <ol class="breadcrumb-list">
                        <li class="breadcrumb-item">
                            <a href="${ctx}/home">首页</a>
                        </li>
                        <c:forEach items="${breadcrumbs}" var="crumb" varStatus="status">
                            <c:choose>
                                <c:when test="${status.last}">
                                    <li class="breadcrumb-item active" aria-current="page">
                                        ${crumb.label}
                                    </li>
                                </c:when>
                                <c:otherwise>
                                    <li class="breadcrumb-item">
                                        <a href="${crumb.url}">${crumb.label}</a>
                                    </li>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </ol>
                </nav>
            </c:if>
            
            <!-- 页面标题 -->
            <c:if test="${not empty pageTitle}">
                <div class="page-header">
                    <h1 class="page-title">${pageTitle}</h1>
                    <c:if test="${not empty pageSubtitle}">
                        <p class="page-subtitle">${pageSubtitle}</p>
                    </c:if>
                </div>
            </c:if>
            
            <!-- 消息提示 -->
            <c:if test="${not empty message}">
                <c:set var="alertType">
                    <c:choose>
                        <c:when test="${not empty messageType}">${messageType}</c:when>
                        <c:otherwise>info</c:otherwise>
                    </c:choose>
                </c:set>
                <div class="alert alert-${alertType} alert-dismissible fade show" role="alert">
                    <div class="alert-content">
                        <c:choose>
                            <c:when test="${messageType eq 'success'}">
                                <i class="icon-check-circle"></i>
                            </c:when>
                            <c:when test="${messageType eq 'error'}">
                                <i class="icon-exclamation-circle"></i>
                            </c:when>
                            <c:when test="${messageType eq 'warning'}">
                                <i class="icon-exclamation-triangle"></i>
                            </c:when>
                            <c:otherwise>
                                <i class="icon-info-circle"></i>
                            </c:otherwise>
                        </c:choose>
                        <span>${message}</span>
                    </div>
                    <button type="button" class="close" data-dismiss="alert" aria-label="关闭">
                        <i class="icon-close"></i>
                    </button>
                </div>
            </c:if>
            
            <!-- 页面内容 -->
            <div class="page-content">
                <c:choose>
                    <c:when test="${not empty contentPage}">
                        <jsp:include page="${contentPage}" flush="true" />
                    </c:when>
                    <c:otherwise>
                        <!-- 默认占位内容：如果未提供 contentPage，则保持空容器 -->
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
    
    <!-- 底部页脚 -->
    <jsp:include page="/templates/common/footer.jsp" />
    
    <!-- 模态框容器 -->
    <div id="modalContainer" class="modal-container"></div>
    
    <!-- JavaScript -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/4.6.2/js/bootstrap.bundle.min.js"></script>
    <script src="${ctx}/js/auth.js"></script>
    
    <!-- 页面特定JavaScript -->
    <c:if test="${not empty customJs}">
        <script src="${ctx}/js/${customJs}"></script>
    </c:if>
    
    <!-- 页面内联脚本 -->
    <c:if test="${not empty pageScript}">
        <script>
            ${pageScript}
        </script>
    </c:if>
    
    <script>
    // 页面加载完成后隐藏加载动画
    window.addEventListener('load', function() {
        setTimeout(function() {
            var loader = document.getElementById('pageLoader');
            if (loader) loader.style.display = 'none';
        }, 300);
    });

    // 全局配置（保持为有效的 JS 对象）
    window.AppConfig = {
        contextPath: '${ctx}',
        basePath: '${basePath}',
        isLoggedIn: ${isLoggedIn},
        // 统一以 null 作为占位，避免因服务端对象序列化导致的脚本错误
        currentUser: null
    };
    </script>
</body>
</html>
