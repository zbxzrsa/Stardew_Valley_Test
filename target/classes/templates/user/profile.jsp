<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="个人资料" pageSubtitle="管理您的账户信息" currentPage="profile" 
                   pageDescription="查看和编辑您的个人资料信息" 
                   breadcrumbs="[{label: '用户中心', url: '${pageContext.request.contextPath}/user'}, {label: '个人资料'}]">

<div class="user-profile-container">
    <div class="profile-sidebar">
        <div class="profile-avatar-section">
            <div class="avatar-container">
                <img src="${pageContext.request.contextPath}/images/avatars/${sessionScope.user.avatarUrl}" 
                     alt="用户头像" 
                     class="avatar-image"
                     onerror="this.src='${pageContext.request.contextPath}/images/avatars/default.png'">
                <div class="avatar-overlay">
                    <button type="button" class="btn-avatar-upload" onclick="document.getElementById('avatarInput').click()">
                        <i class="icon-camera"></i>
                        更换头像
                    </button>
                </div>
            </div>
            <h3 class="user-name">${sessionScope.user.nickname}</h3>
            <p class="user-username">@${sessionScope.user.username}</p>
            <div class="user-level">
                <span class="level-badge level-${sessionScope.user.level}">等级 ${sessionScope.user.level}</span>
            </div>
        </div>
        
        <nav class="profile-nav">
            <ul class="nav-list">
                <li class="nav-item active">
                    <a href="${pageContext.request.contextPath}/user/profile" class="nav-link">
                        <i class="icon-user"></i>
                        个人资料
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/user/security" class="nav-link">
                        <i class="icon-shield"></i>
                        账户安全
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/user/farm" class="nav-link">
                        <i class="icon-farm"></i>
                        我的农场
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/user/history" class="nav-link">
                        <i class="icon-history"></i>
                        计算历史
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/user/statistics" class="nav-link">
                        <i class="icon-chart"></i>
                        数据统计
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/user/settings" class="nav-link">
                        <i class="icon-settings"></i>
                        偏好设置
                    </a>
                </li>
            </ul>
        </nav>
    </div>
    
    <div class="profile-content">
        <div class="profile-header">
            <h2>个人资料</h2>
            <button type="button" class="btn btn-primary" id="editProfileBtn">
                <i class="icon-edit"></i>
                编辑资料
            </button>
        </div>
        
        <form id="profileForm" class="profile-form" action="${pageContext.request.contextPath}/user/profile" method="post" enctype="multipart/form-data">
            <input type="hidden" name="action" value="updateProfile">
            <input type="file" id="avatarInput" name="avatar" accept="image/*" style="display: none;">
            
            <div class="form-section">
                <h3 class="section-title">基本信息</h3>
                <div class="form-grid">
                    <div class="form-group">
                        <label for="nickname" class="form-label">昵称</label>
                        <input type="text" 
                               id="nickname" 
                               name="nickname" 
                               class="form-control" 
                               value="${sessionScope.user.nickname}"
                               maxlength="30"
                               readonly>
                        <div class="invalid-feedback"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="gender" class="form-label">性别</label>
                        <select id="gender" name="gender" class="form-control" disabled>
                            <option value="">请选择性别</option>
                            <option value="male" ${sessionScope.user.gender eq 'male' ? 'selected' : ''}>男</option>
                            <option value="female" ${sessionScope.user.gender eq 'female' ? 'selected' : ''}>女</option>
                            <option value="other" ${sessionScope.user.gender eq 'other' ? 'selected' : ''}>其他</option>
                            <option value="secret" ${sessionScope.user.gender eq 'secret' ? 'selected' : ''}>保密</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="birthday" class="form-label">生日</label>
                        <input type="date" 
                               id="birthday" 
                               name="birthday" 
                               class="form-control" 
                               value="${sessionScope.user.birthday}"
                               disabled>
                    </div>
                    
                    <div class="form-group">
                        <label for="location" class="form-label">所在地</label>
                        <input type="text" 
                               id="location" 
                               name="location" 
                               class="form-control" 
                               value="${sessionScope.user.location}"
                               maxlength="50"
                               readonly>
                    </div>
                </div>
            </div>
            
            <div class="form-section">
                <h3 class="section-title">联系信息</h3>
                <div class="form-grid">
                    <div class="form-group">
                        <label for="email" class="form-label">邮箱地址</label>
                        <input type="email" 
                               id="email" 
                               name="email" 
                               class="form-control" 
                               value="${sessionScope.user.email}"
                               required
                               readonly>
                        <div class="invalid-feedback"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone" class="form-label">手机号码</label>
                        <input type="tel" 
                               id="phone" 
                               name="phone" 
                               class="form-control" 
                               value="${sessionScope.user.phone}"
                               maxlength="11"
                               readonly>
                        <div class="invalid-feedback"></div>
                    </div>
                </div>
            </div>
            
            <div class="form-section">
                <h3 class="section-title">个人简介</h3>
                <div class="form-group">
                    <label for="bio" class="form-label">个人简介</label>
                    <textarea id="bio" 
                              name="bio" 
                              class="form-control" 
                              rows="4"
                              maxlength="500"
                              placeholder="介绍一下自己吧..."
                              readonly>${sessionScope.user.bio}</textarea>
                    <small class="form-text">最多500个字符</small>
                </div>
            </div>
            
            <div class="form-section">
                <h3 class="section-title">账户信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <label>用户名</label>
                        <span>${sessionScope.user.username}</span>
                    </div>
                    <div class="info-item">
                        <label>用户ID</label>
                        <span>${sessionScope.user.id}</span>
                    </div>
                    <div class="info-item">
                        <label>注册时间</label>
                        <span><fmt:formatDate value="${sessionScope.user.createdAt}" pattern="yyyy-MM-dd HH:mm"/></span>
                    </div>
                    <div class="info-item">
                        <label>最后登录</label>
                        <span><fmt:formatDate value="${sessionScope.user.lastLoginAt}" pattern="yyyy-MM-dd HH:mm"/></span>
                    </div>
                    <div class="info-item">
                        <label>账户状态</label>
                        <span class="status-badge status-${sessionScope.user.status}">
                            <c:choose>
                                <c:when test="${sessionScope.user.status eq 'active'}">正常</c:when>
                                <c:when test="${sessionScope.user.status eq 'inactive'}">未激活</c:when>
                                <c:otherwise>已禁用</c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="info-item">
                        <label>邮箱验证</label>
                        <span class="status-badge ${sessionScope.user.emailVerified ? 'status-active' : 'status-inactive'}">
                            ${sessionScope.user.emailVerified ? '已验证' : '未验证'}
                        </span>
                    </div>
                </div>
            </div>
            
            <div class="form-actions" id="formActions" style="display: none;">
                <button type="button" class="btn btn-secondary" id="cancelEditBtn">取消</button>
                <button type="submit" class="btn btn-primary" id="saveProfileBtn">
                    <i class="icon-save"></i>
                    保存更改
                </button>
            </div>
        </form>
    </div>
</div>

</layout:mainLayout>