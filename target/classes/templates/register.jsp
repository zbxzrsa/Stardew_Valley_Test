<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="用户注册" pageSubtitle="创建新账户" currentPage="register" pageDescription="注册星露谷物语计算器账户，开始管理您的农场数据">

<div class="register-container">
    <div class="register-card">
        <div class="register-header">
            <h2 class="register-title">
                <i class="icon-user-plus"></i>
                用户注册
            </h2>
            <p class="register-subtitle">创建您的星露谷物语计算器账户</p>
        </div>
        
        <form id="registerForm" class="register-form" action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-row">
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
                    <small class="form-text">用户名只能包含字母、数字和下划线，长度3-20位</small>
                </div>
                
                <div class="form-group">
                    <label for="nickname" class="form-label">
                        <i class="icon-smile"></i>
                        昵称
                    </label>
                    <input type="text" 
                           id="nickname" 
                           name="nickname" 
                           class="form-control" 
                           placeholder="请输入昵称"
                           maxlength="30">
                    <div class="invalid-feedback" id="nicknameError"></div>
                    <small class="form-text">昵称长度不超过30个字符</small>
                </div>
            </div>
            
            <div class="form-row">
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
                    <small class="form-text">密码长度6-20位，建议包含字母和数字</small>
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword" class="form-label">
                        <i class="icon-lock"></i>
                        确认密码
                    </label>
                    <div class="password-input-group">
                        <input type="password" 
                               id="confirmPassword" 
                               name="confirmPassword" 
                               class="form-control" 
                               placeholder="请再次输入密码"
                               required 
                               maxlength="20"
                               minlength="6">
                        <button type="button" class="password-toggle" id="toggleConfirmPassword">
                            <i class="icon-eye"></i>
                        </button>
                    </div>
                    <div class="invalid-feedback" id="confirmPasswordError"></div>
                    <small class="form-text">请确保两次输入的密码一致</small>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="email" class="form-label">
                        <i class="icon-envelope"></i>
                        邮箱地址
                    </label>
                    <input type="email" 
                           id="email" 
                           name="email" 
                           class="form-control" 
                           placeholder="请输入邮箱地址"
                           required 
                           maxlength="50"
                           pattern="[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}">
                    <div class="invalid-feedback" id="emailError"></div>
                    <small class="form-text">用于找回密码和接收通知</small>
                </div>
                
                <div class="form-group">
                    <label for="phone" class="form-label">
                        <i class="icon-phone"></i>
                        手机号码（可选）
                    </label>
                    <input type="tel" 
                           id="phone" 
                           name="phone" 
                           class="form-control" 
                           placeholder="请输入手机号码"
                           maxlength="11"
                           pattern="1[3-9]\d{9}">
                    <div class="invalid-feedback" id="phoneError"></div>
                    <small class="form-text">用于账户安全验证</small>
                </div>
            </div>
            
            <div class="form-group">
                <label for="gender" class="form-label">
                    <i class="icon-venus-mars"></i>
                    性别（可选）
                </label>
                <select id="gender" name="gender" class="form-control">
                    <option value="">请选择性别</option>
                    <option value="male">男</option>
                    <option value="female">女</option>
                    <option value="other">其他</option>
                    <option value="secret">保密</option>
                </select>
            </div>
            
            <div class="form-group">
                <div class="checkbox-group">
                    <input type="checkbox" id="agreeTerms" name="agreeTerms" required>
                    <label for="agreeTerms" class="checkbox-label">
                        我已阅读并同意 
                        <a href="${pageContext.request.contextPath}/terms" target="_blank" class="link">服务条款</a>
                        和 
                        <a href="${pageContext.request.contextPath}/privacy" target="_blank" class="link">隐私政策</a>
                    </label>
                </div>
                <div class="invalid-feedback" id="agreeTermsError"></div>
            </div>
            
            <c:if test="${not empty requestScope.error}">
                <div class="alert alert-error">
                    <i class="icon-exclamation-circle"></i>
                    <span>${requestScope.error}</span>
                </div>
            </c:if>
            
            <button type="submit" class="btn btn-primary btn-block" id="registerSubmit">
                <i class="icon-user-plus"></i>
                创建账户
            </button>
            
            <div class="form-footer">
                <p class="text-center">
                    已有账户？
                    <a href="${pageContext.request.contextPath}/login" class="link">立即登录</a>
                </p>
            </div>
        </form>
        
        <div class="register-info">
            <h3>注册后可以享受：</h3>
            <ul class="feature-list">
                <li><i class="icon-check"></i> 永久保存计算历史记录</li>
                <li><i class="icon-check"></i> 管理您的农场数据</li>
                <li><i class="icon-check"></i> 查看详细统计信息</li>
                <li><i class="icon-check"></i> 参与社区讨论</li>
                <li><i class="icon-check"></i> 获取最新游戏资讯</li>
                <li><i class="icon-check"></i> 享受更多高级功能</li>
            </ul>
        </div>
    </div>
</div>

</layout:mainLayout>