document.addEventListener('DOMContentLoaded', function() {
    const menuToggle = document.querySelector('.menu-toggle');
    const navLinks = document.querySelector('.nav-links');

    // 仅在页面存在菜单元素时绑定事件，避免空元素报错
    if (menuToggle && navLinks) {
        menuToggle.addEventListener('click', function() {
            navLinks.classList.toggle('active');
            const icon = menuToggle.querySelector('i');
            if (icon) {
                icon.classList.toggle('fa-bars');
                icon.classList.toggle('fa-times');
            }
        });
    }

    // 前端登录守卫：无登录cookie则跳转到登录页（与服务端策略一致）
    try {
        const isPublic = /\/login$|register\.html$/.test(window.location.pathname);
        const hasLoginCookie = document.cookie.split(';').some(c => c.trim().startsWith('loginState=1'));
        if (!isPublic && !hasLoginCookie) {
            window.location.href = '/2025zy1/login';
            return;
        }
    } catch (e) {}

    // 按钮交互：立即开始 -> Steam绑定与存档选择
    const btnStart = document.getElementById('btn-start');
    if (btnStart) {
        btnStart.addEventListener('click', () => {
            const base = location.origin;
            window.location.href = `${base}/2025zy1/account/bind-save`;
        });
    }

    // 了解更多 -> 跳转到论坛（Java服务8083）
    const btnMore = document.getElementById('btn-more');
    if (btnMore) {
        btnMore.addEventListener('click', () => {
            const base = location.origin;
            window.location.href = `${base}/2025zy1/forum`;
        });
    }

    // 动态背景淡化：随着滚动降低Hero背景的透明度
    const hero = document.querySelector('.hero-section');
    function updateHeroBackground() {
        const y = window.scrollY || document.documentElement.scrollTop;
        const alpha = Math.max(0.3, 0.9 - y / 600);
        hero.style.background = `linear-gradient(135deg, rgba(30, 136, 229, ${alpha}) 0%, rgba(100, 181, 246, ${alpha}) 100%)`;
    }
    if (hero) {
        updateHeroBackground();
        window.addEventListener('scroll', updateHeroBackground);
    }

    // 显示存档统计的推荐与鼓励
    const banner = document.getElementById('recommend-banner');
    try {
        const statsStr = localStorage.getItem('stardew_farm_stats');
        if (statsStr && banner) {
            const s = JSON.parse(statsStr);
            const lines = [];
            if (s.days) {
                lines.push(`第${s.days}天，`);
            }
            if (s.money) {
                lines.push(`当前资金 ${s.money}g`);
            }
            if (s.skills) {
                lines.push(`技能等级 农耕${s.skills.farming||0}/采矿${s.skills.mining||0}/觅食${s.skills.foraging||0}/钓鱼${s.skills.fishing||0}/战斗${s.skills.combat||0}`);
            }
            const recommend = s.money < 5000 ? '建议优先种高性价比作物（如蓝莓、草莓），并合理利用肥料提升产量。' : '尝试扩建畜棚与果树园，逐步向酿酒与蜜蜂产线过渡以提高收益。';
            const encourage = s.days && s.days < 20 ? '前期打好基础，耐心耕耘，你的农场会日渐繁荣！' : '已积累不错基础，继续稳扎稳打，打造理想牧场！';
            banner.innerHTML = `<div class="banner-content">${lines.join(' | ')}<br>${recommend}<br><strong>${encourage}</strong></div>`;
            banner.style.display = 'block';
        }
    } catch (e) {}
});
