<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="用户注册" pageSubtitle="创建新账户" currentPage="register" pageDescription="注册星露谷物语计算器账户，开始管理您的农场数据">

<div class="register-container">
    <div class="register-card">
        <div class="register-header">
            <h2 class="register-title"><i class="icon-user-plus"></i> 用户注册</h2>
            <p class="register-subtitle">创建您的星露谷物语计算器账户</p>
        </div>
        <form id="registerForm" class="register-form" action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label for="username" class="form-label"><i class="icon-user"></i> 用户名</label>
                    <input type="text" id="username" name="username" class="form-control" placeholder="请输入用户名" required maxlength="20" pattern="[a-zA-Z0-9_]{3,20}" title="用户名只能包含字母、数字和下划线，长度3-20位">
                    <div class="invalid-feedback" id="usernameError"></div>
                </div>
                <div class="form-group">
                    <label for="nickname" class="form-label"><i class="icon-smile"></i> 昵称</label>
                    <input type="text" id="nickname" name="nickname" class="form-control" placeholder="请输入昵称" maxlength="30">
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="password" class="form-label"><i class="icon-lock"></i> 密码</label>
                    <div class="password-input-group">
                        <input type="password" id="password" name="password" class="form-control" placeholder="请输入密码" required maxlength="20" minlength="6">
                        <button type="button" class="password-toggle" id="togglePassword"><i class="icon-eye"></i></button>
                    </div>
                </div>
                <div class="form-group">
                    <label for="confirmPassword" class="form-label"><i class="icon-lock"></i> 确认密码</label>
                    <div class="password-input-group">
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" placeholder="请再次输入密码" required maxlength="20" minlength="6">
                        <button type="button" class="password-toggle" id="toggleConfirmPassword"><i class="icon-eye"></i></button>
                    </div>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="email" class="form-label"><i class="icon-envelope"></i> 邮箱地址</label>
                    <input type="email" id="email" name="email" class="form-control" placeholder="请输入邮箱地址" required maxlength="50" pattern="[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}">
                </div>
                <div class="form-group">
                    <label for="phone" class="form-label"><i class="icon-phone"></i> 手机号码（可选）</label>
                    <input type="tel" id="phone" name="phone" class="form-control" placeholder="请输入手机号码" maxlength="11" pattern="1[3-9]\d{9}">
                </div>
            </div>
            <div class="form-group">
                <div class="checkbox-group">
                    <input type="checkbox" id="agreeTerms" name="agreeTerms" required>
                    <label for="agreeTerms" class="checkbox-label">我已阅读并同意 <a href="${pageContext.request.contextPath}/terms" target="_blank" class="link">服务条款</a> 和 <a href="${pageContext.request.contextPath}/privacy" target="_blank" class="link">隐私政策</a></label>
                </div>
            </div>
            <button type="submit" class="btn btn-primary btn-block" id="registerSubmit"><i class="icon-user-plus"></i> 创建账户</button>
            <div class="form-footer">
                <p class="text-center">已有账户？ <a href="${pageContext.request.contextPath}/login" class="link">立即登录</a></p>
            </div>
        </form>
    </div>
</div>

</layout:mainLayout>
