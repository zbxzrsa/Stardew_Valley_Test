<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>

<header class="site-header">
    <div class="container">
        <div class="header-content">
            <div class="logo">
                <a href="${ctx}/home">
                    <img src="${ctx}/images/ranch-logo.svg" alt="星露谷物语" class="logo-img">
                    <span class="logo-text">星露谷物语</span>
                </a>
            </div>
            
            <nav class="main-nav">
                <ul class="nav-list">
                    <c:set var="homeActiveClass">
                        <c:choose>
                            <c:when test="${param.currentPage eq 'home'}">active</c:when>
                            <c:otherwise></c:otherwise>
                        </c:choose>
                    </c:set>
                    <li class="nav-item">
                        <a href="${ctx}/home" class="nav-link ${homeActiveClass}">
                            <i class="icon-home"></i>首页
                        </a>
                    </li>
                    <c:set var="calcActiveClass">
                        <c:choose>
                            <c:when test="${param.currentPage eq 'calculator'}">active</c:when>
                            <c:otherwise></c:otherwise>
                        </c:choose>
                    </c:set>
                    <li class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle ${calcActiveClass}">
                            <i class="icon-calculator"></i>计算器
                        </a>
                        <ul class="dropdown-menu">
                            <li><a href="${ctx}/calculator/crop">作物利润计算器</a></li>
                            <li><a href="${ctx}/calculator/animal">动物利润计算器</a></li>
                        </ul>
                    </li>
                    <c:set var="farmActiveClass">
                        <c:choose>
                            <c:when test="${param.currentPage eq 'farm'}">active</c:when>
                            <c:otherwise></c:otherwise>
                        </c:choose>
                    </c:set>
                    <li class="nav-item">
                        <a href="${ctx}/farm/dashboard" class="nav-link ${farmActiveClass}">
                            <i class="icon-farm"></i>农场管理
                        </a>
                    </li>
                    <c:set var="wikiActiveClass">
                        <c:choose>
                            <c:when test="${param.currentPage eq 'wiki'}">active</c:when>
                            <c:otherwise></c:otherwise>
                        </c:choose>
                    </c:set>
                    <li class="nav-item">
                        <a href="${ctx}/wiki" class="nav-link ${wikiActiveClass}">
                            <i class="icon-wiki"></i>游戏百科
                        </a>
                    </li>
                </ul>
            </nav>
            
            <div class="user-actions">
                <c:choose>
                    <c:when test="${isLoggedIn}">
                        <div class="user-menu dropdown">
                            <a href="#" class="user-avatar dropdown-toggle">
                                <img src="${ctx}/images/avatar/${currentUser.avatarUrl}" alt="头像" class="avatar-img">
                                <span class="username">${currentUser.username}</span>
                                <c:if test="${currentUser.coins > 0}">
                                    <span class="user-coins">💰 ${currentUser.coins}</span>
                                </c:if>
                            </a>
                            <ul class="dropdown-menu">
                                <li><a href="${ctx}/user/profile">个人中心</a></li>
                                <li><a href="${ctx}/user/settings">账号设置</a></li>
                                <li><a href="${ctx}/user/statistics">数据统计</a></li>
                                <li class="divider"></li>
                                <c:if test="${isAdmin}">
                                    <li><a href="${ctx}/admin/dashboard">管理后台</a></li>
                                    <li class="divider"></li>
                                </c:if>
                                <li><a href="${ctx}/logout">退出登录</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="guest-actions">
                            <a href="${ctx}/login" class="btn btn-outline">登录</a>
                            <a href="${ctx}/register" class="btn btn-primary">注册</a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <button class="mobile-menu-toggle" id="mobileMenuToggle">
                <span></span>
                <span></span>
                <span></span>
            </button>
        </div>
    </div>
</header>

<!-- 移动端导航 -->
<nav class="mobile-nav" id="mobileNav">
    <div class="mobile-nav-content">
        <ul class="mobile-nav-list">
            <li><a href="${ctx}/home">首页</a></li>
            <li>
                <a href="#" class="mobile-dropdown-toggle">计算器</a>
                <ul class="mobile-dropdown-menu">
                    <li><a href="${ctx}/calculator/crop">作物利润计算器</a></li>
                    <li><a href="${ctx}/calculator/animal">动物利润计算器</a></li>
                </ul>
            </li>
            <li><a href="${ctx}/farm/dashboard">农场管理</a></li>
            <li><a href="${ctx}/wiki">游戏百科</a></li>
        </ul>
        <c:choose>
            <c:when test="${isLoggedIn}">
                <div class="mobile-user-info">
                    <img src="${ctx}/images/avatar/${currentUser.avatarUrl}" alt="头像" class="mobile-avatar">
                    <span>${currentUser.username}</span>
                </div>
                <ul class="mobile-user-menu">
                    <li><a href="${ctx}/user/profile">个人中心</a></li>
                    <li><a href="${ctx}/user/settings">账号设置</a></li>
                    <c:if test="${isAdmin}">
                        <li><a href="${ctx}/admin/dashboard">管理后台</a></li>
                    </c:if>
                    <li><a href="${ctx}/logout">退出登录</a></li>
                </ul>
            </c:when>
            <c:otherwise>
                <div class="mobile-guest-actions">
                    <a href="${ctx}/login" class="btn btn-outline">登录</a>
                    <a href="${ctx}/register" class="btn btn-primary">注册</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</nav>
