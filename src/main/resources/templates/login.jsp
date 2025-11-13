<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="用户登录" pageSubtitle="登录您的账户" currentPage="login" pageDescription="登录星露谷物语计算器账户，管理您的农场数据">

<div class="login-container">
    <div class="login-card">
        <div class="login-header">
            <h2 class="login-title">
                <i class="icon-user"></i>
                用户登录
            </h2>
            <p class="login-subtitle">欢迎回到星露谷物语计算器</p>
        </div>
        
        <form id="loginForm" class="login-form" action="${pageContext.request.contextPath}/login" method="post">
            <input type="hidden" name="redirectUrl" value="${param.redirectUrl}">
            
            <div class="form-group">
                <label for="username" class="form-label">
                    <i class="icon-user"></i>
                    用户名
                </label>
                <input type="text" 
                       id="username" 
                       name="username" 
                       class="form-control" 
                       placeholder="请输入用户名"
                       required 
                       maxlength="20"
                       pattern="[a-zA-Z0-9_]{3,20}"
                       title="用户名只能包含字母、数字和下划线，长度3-20位">
                <div class="invalid-feedback" id="usernameError"></div>
            </div>
            
            <div class="form-group">
                <label for="password" class="form-label">
                    <i class="icon-lock"></i>
                    密码
                </label>
                <div class="password-input-group">
                    <input type="password" 
                           id="password" 
                           name="password" 
                           class="form-control" 
                           placeholder="请输入密码"
                           required 
                           maxlength="20"
                           minlength="6">
                    <button type="button" class="password-toggle" id="togglePassword">
                        <i class="icon-eye"></i>
                    </button>
                </div>
                <div class="invalid-feedback" id="passwordError"></div>
            </div>
            
            <div class="form-group">
                <div class="checkbox-group">
                    <input type="checkbox" id="rememberMe" name="rememberMe" value="true">
                    <label for="rememberMe" class="checkbox-label">
                        记住我（7天内自动登录）
                    </label>
                </div>
            </div>
            
            <c:if test="${not empty requestScope.error}">
                <div class="alert alert-error">
                    <i class="icon-exclamation-circle"></i>
                    <span>${requestScope.error}</span>
                </div>
            </c:if>
            
            <button type="submit" class="btn btn-primary btn-block" id="loginSubmit">
                <i class="icon-login"></i>
                登录
            </button>
            
            <div class="form-footer">
                <p class="text-center">
                    还没有账户？
                    <a href="${pageContext.request.contextPath}/register" class="link">立即注册</a>
                </p>
                <p class="text-center">
                    <a href="${pageContext.request.contextPath}/forgot-password" class="link">忘记密码？</a>
                </p>
            </div>
        </form>
        
        <div class="login-divider">
            <span>或者</span>
        </div>
        
        <div class="social-login">
            <p class="text-center">使用第三方账户登录</p>
            <div class="social-buttons">
                <button type="button" class="btn btn-social btn-wechat" disabled title="微信登录（开发中）">
                    <i class="icon-wechat"></i>
                    微信登录
                </button>
                <button type="button" class="btn btn-social btn-qq" disabled title="QQ登录（开发中）">
                    <i class="icon-qq"></i>
                    QQ登录
                </button>
            </div>
        </div>
    </div>
    
    <div class="login-info">
        <h3>登录后可以享受：</h3>
        <ul class="feature-list">
            <li><i class="icon-check"></i> 保存计算历史记录</li>
            <li><i class="icon-check"></i> 管理您的农场数据</li>
            <li><i class="icon-check"></i> 查看详细统计信息</li>
            <li><i class="icon-check"></i> 参与社区讨论</li>
            <li><i class="icon-check"></i> 获取最新游戏资讯</li>
        </ul>
    </div>
</div>

</layout:mainLayout>