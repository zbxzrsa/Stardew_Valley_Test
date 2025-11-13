<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>

<footer class="site-footer">
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h3>星露谷物语计算器</h3>
                <p>专业的星露谷物语游戏辅助工具，帮助玩家优化农场管理，计算利润收益。</p>
                <div class="social-links">
                    <a href="#" class="social-link" title="GitHub">
                        <i class="icon-github"></i>
                    </a>
                    <a href="#" class="social-link" title="联系我们">
                        <i class="icon-email"></i>
                    </a>
                </div>
            </div>
            
            <div class="footer-section">
                <h4>功能导航</h4>
                <ul class="footer-links">
                    <li><a href="${ctx}/calculator/crop">作物利润计算器</a></li>
                    <li><a href="${ctx}/calculator/animal">动物利润计算器</a></li>
                    <li><a href="${ctx}/farm/dashboard">农场管理</a></li>
                    <li><a href="${ctx}/wiki">游戏百科</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h4>用户中心</h4>
                <ul class="footer-links">
                    <c:choose>
                        <c:when test="${isLoggedIn}">
                            <li><a href="${ctx}/user/profile">个人中心</a></li>
                            <li><a href="${ctx}/user/settings">账号设置</a></li>
                            <li><a href="${ctx}/logout">退出登录</a></li>
                        </c:when>
                        <c:otherwise>
                            <li><a href="${ctx}/login">用户登录</a></li>
                            <li><a href="${ctx}/register">用户注册</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
            
            <div class="footer-section">
                <h4>帮助与支持</h4>
                <ul class="footer-links">
                    <li><a href="${ctx}/help">使用帮助</a></li>
                    <li><a href="${ctx}/about">关于我们</a></li>
                    <li><a href="${ctx}/contact">联系我们</a></li>
                    <li><a href="${ctx}/privacy">隐私政策</a></li>
                </ul>
            </div>
        </div>
        
        <div class="footer-bottom">
            <div class="footer-info">
                <p>&copy; 2024 星露谷物语计算器. 保留所有权利.</p>
                <p>本网站为星露谷物语游戏爱好者制作，仅供学习交流使用。</p>
            </div>
            <div class="footer-stats">
                <span class="online-users">
                    <i class="icon-users"></i>
                    在线用户: <span id="onlineUsers">0</span>
                </span>
            </div>
        </div>
    </div>
</footer>

<!-- 回到顶部按钮 -->
<button class="back-to-top" id="backToTop" title="回到顶部">
    <i class="icon-arrow-up"></i>
</button>

<!-- JavaScript -->
<script src="${ctx}/js/common.js"></script>
<script>
// 更新在线用户数
document.addEventListener('DOMContentLoaded', function() {
    updateOnlineUsers();
    setInterval(updateOnlineUsers, 30000); // 每30秒更新一次
});

function updateOnlineUsers() {
    fetch('${ctx}/api/online-users')
        .then(response => response.json())
        .then(data => {
            const onlineUsersElement = document.getElementById('onlineUsers');
            if (onlineUsersElement) {
                onlineUsersElement.textContent = data.count || 0;
            }
        })
        .catch(error => console.error('获取在线用户数失败:', error));
}

// 回到顶部功能
document.getElementById('backToTop').addEventListener('click', function() {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});

// 显示/隐藏回到顶部按钮
window.addEventListener('scroll', function() {
    const backToTop = document.getElementById('backToTop');
    if (window.pageYOffset > 300) {
        backToTop.classList.add('show');
    } else {
        backToTop.classList.remove('show');
    }
});
</script>
