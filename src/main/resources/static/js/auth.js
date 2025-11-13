/**
 * @file 用户注册与登录逻辑
 * @description 本地存储模拟账号注册和登录，支持后端API对接
 * @author
 */

/**
 * 本地存储模拟账号注册和登录
 * 注册信息保存在 localStorage['stardew_users']，登录状态保存在 localStorage['stardew_login']
 */

/**
 * 获取表单元素工具函数
 * @param {string} id 元素ID
 * @returns {HTMLElement|null}
 */
function $(id) {
    return document.getElementById(id);
}

/**
 * 显示消息提示
 * @param {HTMLElement} el 提示元素
 * @param {string} msg 提示内容
 * @param {string} color 颜色
 */
function showMsg(el, msg, color = '#e53935') {
    el.textContent = msg;
    el.style.color = color;
    el.classList.remove('fade-in');
    // 触发动画
    void el.offsetWidth;
    el.classList.add('fade-in');
}

/**
 * 禁用/启用按钮
 * @param {HTMLButtonElement} btn 按钮元素
 * @param {boolean} disabled 是否禁用
 * @param {string} originalText 按钮原始文本
 */
function setBtnLoading(btn, disabled, originalText = null) {
    btn.disabled = disabled;
    if (disabled) {
        btn.originalText = btn.textContent;
        btn.classList.add('loading');
        btn.textContent = '处理中...';
    } else {
        btn.classList.remove('loading');
        if (originalText || btn.originalText) {
            btn.textContent = originalText || btn.originalText;
        }
    }
}

/**
 * 验证用户输入
 * @param {Object} data 用户输入数据
 * @param {HTMLElement} msgEl 消息显示元素
 * @returns {boolean} 验证结果
 */
function validateInput(data, msgEl) {
    const { username, password, confirmPassword } = data;
    
    // 通用验证
    if (!username || !password) {
        showMsg(msgEl, '用户名和密码不能为空');
        return false;
    }
    
    // 用户名验证
    if (username.length < 3) {
        showMsg(msgEl, '用户名至少3个字符');
        return false;
    }
    
    if (!/^[a-zA-Z0-9_\u4e00-\u9fa5]+$/.test(username)) {
        showMsg(msgEl, '用户名只能包含字母、数字、下划线和中文');
        return false;
    }
    
    // 密码验证
    if (password.length < 6) {
        showMsg(msgEl, '密码至少6位');
        return false;
    }
    
    // 注册时的确认密码验证
    if (confirmPassword !== undefined && password !== confirmPassword) {
        showMsg(msgEl, '两次输入的密码不一致');
        return false;
    }
    
    return true;
}

/**
 * 简单加密密码（实际应用中应使用更安全的方式）
 * @param {string} password 原始密码
 * @returns {string} 加密后的密码
 */
function encryptPassword(password) {
    // 简单的加密方式，实际应用中应使用更安全的方式
    return btoa(password + '_stardew_salt');
}

// 检查登录状态
function checkLoginStatus() {
    const isLoggedIn = localStorage.getItem('stardew_login');
    const loginStatusEl = $('login-status');
    
    if (isLoggedIn && loginStatusEl) {
        loginStatusEl.innerHTML = `
            <span>欢迎回来，${isLoggedIn}</span>
            <button id="logout-btn" class="logout-btn">退出登录</button>
        `;
        
        $('logout-btn').addEventListener('click', () => {
            localStorage.removeItem('stardew_login');
            // 清除登录cookie
            document.cookie = 'stardew_login=; Max-Age=0; path=/';
            window.location.reload();
        });
    }
}

// 页面加载完成后检查登录状态
document.addEventListener('DOMContentLoaded', checkLoginStatus);

/**
 * 密码显示/隐藏切换（带守卫）
 */
function setupPasswordToggle() {
    try {
        const buttons = document.querySelectorAll('.toggle-password');
        if (!buttons || buttons.length === 0) return;
        buttons.forEach(btn => {
            btn.addEventListener('click', function() {
                const container = this.parentElement;
                if (!container) return;
                const input = container.querySelector('input');
                const icon = this.querySelector('i');
                if (!input) return;
                const isPassword = input.type === 'password';
                input.type = isPassword ? 'text' : 'password';
                if (icon) {
                    icon.classList.toggle('fa-eye', !isPassword);
                    icon.classList.toggle('fa-eye-slash', isPassword);
                }
            });
        });
    } catch (e) {
        console.warn('setupPasswordToggle error:', e);
    }
}

document.addEventListener('DOMContentLoaded', setupPasswordToggle);

// 适配 JSP 登录/注册页的密码可视化按钮
document.addEventListener('DOMContentLoaded', function() {
    function bindToggle(btnId, inputId) {
        const btn = document.getElementById(btnId);
        const input = document.getElementById(inputId);
        if (!btn || !input) return;
        btn.addEventListener('click', function() {
            const isPwd = input.type === 'password';
            input.type = isPwd ? 'text' : 'password';
        });
    }
    bindToggle('togglePassword', 'password');
    bindToggle('toggleConfirmPassword', 'confirmPassword');
});

// 注册逻辑
if ($('registerForm')) {
    const form = $('registerForm');
    const usernameInput = $('register-username');
    const passwordInput = $('register-password');
    const confirmPasswordInput = $('register-confirm-password');
    const msg = $('register-msg');
    const btn = $('register-btn');
    
    // 实时验证
    usernameInput.addEventListener('blur', () => {
        const username = usernameInput.value.trim();
        if (username && username.length < 3) {
            showMsg(msg, '用户名至少3个字符');
        } else if (username && !/^[a-zA-Z0-9_\u4e00-\u9fa5]+$/.test(username)) {
            showMsg(msg, '用户名只能包含字母、数字、下划线和中文');
        } else {
            msg.textContent = '';
        }
    });
    
    form.onsubmit = function(e) {
        e.preventDefault();
        const username = usernameInput.value.trim();
        const password = passwordInput.value;
        const confirmPassword = confirmPasswordInput ? confirmPasswordInput.value : password;
        
        // 验证输入
        if (!validateInput({ username, password, confirmPassword }, msg)) {
            return;
        }
        
        setBtnLoading(btn, true);
        
        // 检查用户名是否存在
        let users = JSON.parse(localStorage.getItem('stardew_users') || '{}');
        if (users[username]) {
            showMsg(msg, '用户名已存在');
            setBtnLoading(btn, false);
            return;
        }
        
        // 存储加密后的密码
        users[username] = encryptPassword(password);
        localStorage.setItem('stardew_users', JSON.stringify(users));
        
        showMsg(msg, '注册成功，正在跳转到登录...', '#4CAF50');
        setTimeout(() => {
            window.location.href = 'login.html';
        }, 1200);
    };
}

// 登录逻辑（若设置 data-server-auth="true"，则不拦截，交由后端处理）
if ($('loginForm')) {
    const form = $('loginForm');
    const usernameInput = $('login-username');
    const passwordInput = $('login-password');
    const rememberMeInput = $('login-remember');
    const msg = $('login-msg');
    const btn = $('login-btn');
    
    // 检查是否有记住的用户名
    const rememberedUser = localStorage.getItem('stardew_remembered_user');
    if (rememberedUser && usernameInput) {
        usernameInput.value = rememberedUser;
        if (rememberMeInput) {
            rememberMeInput.checked = true;
        }
    }
    
    if (form && form.dataset && form.dataset.serverAuth === 'true') {
        // 后端登录：不拦截提交
        // 同时保留“记住用户名”的本地体验
        form.addEventListener('submit', () => {
            const username = usernameInput?.value?.trim();
            const rememberMe = !!(rememberMeInput && rememberMeInput.checked);
            if (rememberMe && username) {
                localStorage.setItem('stardew_remembered_user', username);
            } else {
                localStorage.removeItem('stardew_remembered_user');
            }
        });
    } else {
    form.onsubmit = async function(e) {
        e.preventDefault();
        const username = usernameInput.value.trim();
        const password = passwordInput.value;
        const rememberMe = rememberMeInput ? rememberMeInput.checked : false;
        
        // 验证输入
        if (!validateInput({ username, password }, msg)) {
            return;
        }
        
        setBtnLoading(btn, true);
        
        try {
            // 尝试API登录
            try {
                const res = await fetch('http://localhost:3000/api/login', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ username, password })
                }).then(r => r.json());
                
                if (res.success) {
                    handleSuccessfulLogin(username, rememberMe);
                    return;
                }
            } catch (err) {
                console.log('API登录失败，尝试本地登录');
            }
            
            // 本地登录逻辑
            const users = JSON.parse(localStorage.getItem('stardew_users') || '{}');
            if (!users[username] || users[username] !== encryptPassword(password)) {
                showMsg(msg, '用户名或密码错误');
                setBtnLoading(btn, false);
                return;
            }
            
            handleSuccessfulLogin(username, rememberMe);
            
        } catch (err) {
            showMsg(msg, '登录失败，请稍后重试');
            setBtnLoading(btn, false);
        }
    };
    }
    
    function handleSuccessfulLogin(username, rememberMe) {
        // 保存登录状态
        localStorage.setItem('stardew_login', username);
        // 设置登录cookie，供服务端守卫使用
        document.cookie = `stardew_login=${encodeURIComponent(username)}; path=/; SameSite=Lax`;
        
        // 记住用户名
        if (rememberMe) {
            localStorage.setItem('stardew_remembered_user', username);
        } else {
            localStorage.removeItem('stardew_remembered_user');
        }
        
        showMsg(msg, '登录成功，正在进入主页...', '#4CAF50');
        setTimeout(() => {
            window.location.href = '/2025zy1/home';
        }, 1000);
    }
}
