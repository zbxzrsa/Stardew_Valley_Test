/**
 * 初始化产品过滤功能
 */
function initializeProductFilter() {
    const filterBtns = document.querySelectorAll('.filter-btn');
    const productCards = document.querySelectorAll('.product-card');
    
    filterBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            // 移除所有按钮的active类
            filterBtns.forEach(b => b.classList.remove('active'));
            // 添加当前按钮的active类
            btn.classList.add('active');
            
            const filter = btn.dataset.filter;
            
            productCards.forEach(card => {
                if (filter === 'all' || card.dataset.category === filter) {
                    card.style.display = '';
                    // 添加动画效果
                    card.style.animation = 'none';
                    card.offsetHeight; // 触发重绘
                    card.style.animation = 'fadeInScale 0.5s ease forwards';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });
}

/**
 * 初始化季节效果
 */
function initializeSeasonEffects() {
    const seasonColors = {
        spring: {
            primary: '#4CAF50',
            accent: '#8BC34A',
            bg: '#e8f5e9'
        },
        summer: {
            primary: '#FF9800',
            accent: '#FFC107',
            bg: '#FFF3E0'
        },
        fall: {
            primary: '#795548',
            accent: '#A1887F',
            bg: '#EFEBE9'
        },
        winter: {
            primary: '#2196F3',
            accent: '#90CAF9',
            bg: '#E3F2FD'
        }
    };

    const seasonButtons = document.createElement('div');
    seasonButtons.className = 'season-switcher';
    seasonButtons.innerHTML = `
        <button data-season="spring" class="active">春季</button>
        <button data-season="summer">夏季</button>
        <button data-season="fall">秋季</button>
        <button data-season="winter">冬季</button>
    `;

    document.querySelector('.breeding-hero').after(seasonButtons);

    // 切换季节效果
    seasonButtons.querySelectorAll('button').forEach(btn => {
        btn.addEventListener('click', () => {
            const season = btn.dataset.season;
            const colors = seasonColors[season];
            
            // 更新CSS变量
            document.documentElement.style.setProperty('--bg-color', colors.bg);
            document.documentElement.style.setProperty('--primary-color', colors.primary);
            document.documentElement.style.setProperty('--accent-color', colors.accent);
            
            // 更新按钮状态
            seasonButtons.querySelectorAll('button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            
            // 添加过渡动画
            document.body.style.transition = 'background-color 0.5s ease';
            
            // 更新动物状态
            updateAnimalStatus(season);
        });
    });
}

/**
 * 更新动物状态
 * @param {string} season - 当前季节
 */
function updateAnimalStatus(season) {
    const animals = document.querySelectorAll('.animal-basic');
    
    animals.forEach(animal => {
        const statusIndicator = document.createElement('div');
        statusIndicator.className = 'season-status';
        
        // 根据季节更新动物状态
        const status = getAnimalSeasonStatus(animal, season);
        statusIndicator.innerHTML = `
            <div class="status-icon ${status.state}">
                <i class="fas ${status.icon}"></i>
            </div>
            <div class="status-text">${status.text}</div>
        `;
        
        // 更新或添加状态指示器
        const existingStatus = animal.querySelector('.season-status');
        if (existingStatus) {
            animal.replaceChild(statusIndicator, existingStatus);
        } else {
            animal.appendChild(statusIndicator);
        }
    });
}

/**
 * 获取动物季节状态
 * @param {HTMLElement} animal - 动物元素
 * @param {string} season - 当前季节
 * @returns {Object} 状态对象
 */
function getAnimalSeasonStatus(animal, season) {
    const animalName = animal.querySelector('h3').textContent;
    
    // 模拟不同动物在不同季节的状态
    const statusMap = {
        '鸡': {
            spring: { state: 'happy', icon: 'fa-sun', text: '春季产蛋量增加' },
            summer: { state: 'normal', icon: 'fa-temperature-high', text: '需要遮阳' },
            fall: { state: 'happy', icon: 'fa-leaf', text: '秋季状态良好' },
            winter: { state: 'warning', icon: 'fa-snowflake', text: '需要保暖' }
        },
        // 添加其他动物的季节状态...
    };

    return statusMap[animalName]?.[season] || 
           { state: 'normal', icon: 'fa-check', text: '状态正常' };
}

/**
 * 初始化动物心情监测系统
 */
function initializeMoodMonitoring() {
    const moodMonitor = document.createElement('div');
    moodMonitor.className = 'mood-monitor';
    moodMonitor.innerHTML = `
        <div class="monitor-header">
            <h3>牧场心情监测</h3>
            <div class="monitor-controls">
                <button class="refresh-btn">
                    <i class="fas fa-sync-alt"></i>
                    刷新数据
                </button>
                <span class="last-update">上次更新: 刚刚</span>
            </div>
        </div>
        <div class="monitor-grid"></div>
    `;

    // 插入到动物内容区域前
    document.querySelector('#animals-content').prepend(moodMonitor);
    
    // 初始化监测数据
    updateMoodData();
    
    // 设置定时刷新
    setInterval(updateMoodData, 30000);
    
    // 刷新按钮事件
    moodMonitor.querySelector('.refresh-btn').addEventListener('click', () => {
        updateMoodData();
        updateLastUpdateTime();
    });
}

/**
 * 更新心情监测数据
 */
function updateMoodData() {
    const monitorGrid = document.querySelector('.monitor-grid');
    const animals = document.querySelectorAll('.animal-basic');
    
    monitorGrid.innerHTML = '';
    
    animals.forEach(animal => {
        const name = animal.querySelector('h3').textContent;
        const moodData = generateMoodData();
        
        const moodCard = document.createElement('div');
        moodCard.className = 'mood-card';
        moodCard.innerHTML = `
            <div class="mood-header">
                <img src="${animal.querySelector('img').src}" alt="${name}">
                <h4>${name}</h4>
            </div>
            <div class="mood-stats">
                <div class="mood-bar">
                    <div class="mood-level" style="width: ${moodData.happiness}%"></div>
                    <span>心情: ${moodData.happiness}%</span>
                </div>
                <div class="energy-bar">
                    <div class="energy-level" style="width: ${moodData.energy}%"></div>
                    <span>精力: ${moodData.energy}%</span>
                </div>
            </div>
            <div class="mood-factors">
                ${generateMoodFactors(moodData.factors)}
            </div>
            <div class="mood-suggestion">
                <i class="fas fa-lightbulb"></i>
                <span>${moodData.suggestion}</span>
            </div>
        `;
        
        monitorGrid.appendChild(moodCard);
    });
}

/**
 * 生成模拟心情数据
 */
function generateMoodData() {
    const happiness = Math.floor(Math.random() * 30) + 70;
    const energy = Math.floor(Math.random() * 40) + 60;
    
    const factors = [
        { icon: 'fa-sun', text: '天气晴朗', impact: '+5%' },
        { icon: 'fa-home', text: '居住环境', impact: '+8%' },
        { icon: 'fa-heart', text: '主人关爱', impact: '+10%' }
    ];
    
    const suggestions = [
        '建议增加户外活动时间',
        '可以添加一些玩具',
        '适当增加食物种类',
        '需要多加抚摸'
    ];
    
    return {
        happiness,
        energy,
        factors,
        suggestion: suggestions[Math.floor(Math.random() * suggestions.length)]
    };
}

/**
 * 生成心情影响因素HTML
 */
function generateMoodFactors(factors) {
    return factors.map(factor => `
        <div class="factor-item">
            <i class="fas ${factor.icon}"></i>
            <span>${factor.text}</span>
            <span class="impact">${factor.impact}</span>
        </div>
    `).join('');
}

/**
 * 更新最后更新时间
 */
function updateLastUpdateTime() {
    const timeElement = document.querySelector('.last-update');
    const now = new Date();
    timeElement.textContent = `上次更新: ${now.getHours()}:${String(now.getMinutes()).padStart(2, '0')}`;
}

/**
 * 初始化天气系统
 */
function initializeWeatherSystem() {
    const weatherPanel = document.createElement('div');
    weatherPanel.className = 'weather-panel';
    weatherPanel.innerHTML = `
        <div class="weather-header">
            <h3>牧场天气</h3>
            <div class="weather-time"></div>
        </div>
        <div class="weather-content">
            <div class="current-weather">
                <i class="weather-icon fas fa-sun"></i>
                <div class="weather-info">
                    <div class="temperature">22°C</div>
                    <div class="humidity">湿度: 65%</div>
                </div>
            </div>
            <div class="weather-effects">
                <div class="effect-item positive">
                    <i class="fas fa-leaf"></i>
                    <span>作物生长速度 +10%</span>
                </div>
                <div class="effect-item neutral">
                    <i class="fas fa-tint"></i>
                    <span>需要浇水量正常</span>
                </div>
            </div>
        </div>
        <div class="weather-forecast"></div>
    `;

    document.querySelector('.breeding-hero').after(weatherPanel);
    updateWeather();
    setInterval(updateWeather, 60000);
}

/**
 * 更新天气信息
 */
function updateWeather() {
    const weatherTypes = [
        { icon: 'fa-sun', name: '晴天', temp: '22-26', effects: ['作物生长速度 +10%', '动物心情 +5%'] },
        { icon: 'fa-cloud-sun', name: '多云', temp: '20-24', effects: ['普通生长速度', '动物活力 +3%'] },
        { icon: 'fa-cloud-rain', name: '小雨', temp: '18-22', effects: ['无需浇水', '动物待在室内'] },
        { icon: 'fa-cloud', name: '阴天', temp: '19-23', effects: ['生长速度 -5%', '动物心情普通'] }
    ];

    const currentWeather = weatherTypes[Math.floor(Math.random() * weatherTypes.length)];
    const weatherPanel = document.querySelector('.weather-panel');
    
    // 更新天气图标和信息
    weatherPanel.querySelector('.weather-icon').className = `weather-icon fas ${currentWeather.icon}`;
    weatherPanel.querySelector('.temperature').textContent = `${Math.floor(Math.random() * (26-18) + 18)}°C`;
    
    // 更新时间
    const now = new Date();
    weatherPanel.querySelector('.weather-time').textContent = 
        `${now.getHours()}:${String(now.getMinutes()).padStart(2, '0')}`;
    
    // 更新天气效果
    updateWeatherEffects(currentWeather.effects);
    
    // 生成天气预报
    generateWeatherForecast(weatherTypes);
}

/**
 * 更新天气效果
 */
function updateWeatherEffects(effects) {
    const effectsContainer = document.querySelector('.weather-effects');
    effectsContainer.innerHTML = effects.map(effect => `
        <div class="effect-item ${getEffectType(effect)}">
            <i class="fas ${getEffectIcon(effect)}"></i>
            <span>${effect}</span>
        </div>
    `).join('');
}

/**
 * 获取效果类型
 */
function getEffectType(effect) {
    if (effect.includes('+')) return 'positive';
    if (effect.includes('-')) return 'negative';
    return 'neutral';
}

/**
 * 获取效果图标
 */
function getEffectIcon(effect) {
    if (effect.includes('生长')) return 'fa-seedling';
    if (effect.includes('心情')) return 'fa-heart';
    if (effect.includes('活力')) return 'fa-bolt';
    if (effect.includes('浇水')) return 'fa-tint';
    return 'fa-info-circle';
}

/**
 * 生成天气预报
 */
function generateWeatherForecast(weatherTypes) {
    const forecastContainer = document.querySelector('.weather-forecast');
    const forecast = Array.from({length: 5}, () => 
        weatherTypes[Math.floor(Math.random() * weatherTypes.length)]
    );
    
    forecastContainer.innerHTML = `
        <h4>未来天气</h4>
        <div class="forecast-grid">
            ${forecast.map((weather, index) => `
                <div class="forecast-item">
                    <div class="forecast-day">${getDayName(index)}</div>
                    <i class="fas ${weather.icon}"></i>
                    <div class="forecast-temp">${weather.temp}°C</div>
                </div>
            `).join('')}
        </div>
    `;
}

/**
 * 获取星期名称
 */
function getDayName(offset) {
    const days = ['今天', '明天', '后天', '第四天', '第五天'];
    return days[offset];
}

/**
 * 初始化动物互动系统
 */
function initializeAnimalInteraction() {
    const interactionPanel = document.createElement('div');
    interactionPanel.className = 'interaction-panel';
    interactionPanel.innerHTML = `
        <div class="interaction-header">
            <h3>动物互动</h3>
            <div class="interaction-stats">
                <div class="friendship-level">
                    <i class="fas fa-heart"></i>
                    <span class="level-text">友好度: 0</span>
                </div>
                <div class="daily-tasks">
                    <i class="fas fa-tasks"></i>
                    <span class="tasks-text">今日任务: 0/3</span>
                </div>
            </div>
        </div>
        <div class="interaction-content">
            <div class="interaction-buttons"></div>
            <div class="interaction-log"></div>
        </div>
        <div class="daily-rewards">
            <h4>每日奖励进度</h4>
            <div class="reward-progress">
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 0%"></div>
                </div>
                <span class="progress-text">0/100</span>
            </div>
        </div>
    `;

    document.querySelector('.mood-monitor').after(interactionPanel);
    initializeInteractionButtons();
    initializeDailyTasks();
}

/**
 * 初始化互动按钮
 */
function initializeInteractionButtons() {
    const buttonsContainer = document.querySelector('.interaction-buttons');
    const interactions = [
        { icon: 'fa-hand-sparkles', text: '抚摸', effect: '友好度 +5' },
        { icon: 'fa-apple-alt', text: '喂食', effect: '心情 +10' },
        { icon: 'fa-shower', text: '清洁', effect: '清洁度 +15' },
        { icon: 'fa-gamepad', text: '玩耍', effect: '活力 +10' }
    ];

    interactions.forEach(interaction => {
        const button = document.createElement('button');
        button.className = 'interaction-btn';
        button.innerHTML = `
            <i class="fas ${interaction.icon}"></i>
            <span>${interaction.text}</span>
            <div class="effect-tooltip">${interaction.effect}</div>
        `;

        button.addEventListener('click', () => {
            performInteraction(interaction);
        });

        buttonsContainer.appendChild(button);
    });
}

/**
 * 执行互动操作
 */
function performInteraction(interaction) {
    const log = document.querySelector('.interaction-log');
    const friendshipLevel = document.querySelector('.friendship-level .level-text');
    const currentLevel = parseInt(friendshipLevel.textContent.split(': ')[1]);
    
    // 创建互动效果
    const effect = document.createElement('div');
    effect.className = 'interaction-effect';
    effect.innerHTML = `
        <i class="fas ${interaction.icon}"></i>
        <span>${interaction.text}成功！${interaction.effect}</span>
    `;
    
    log.prepend(effect);
    
    // 更新友好度
    friendshipLevel.textContent = `友好度: ${currentLevel + 5}`;
    
    // 更新进度条
    updateRewardProgress(5);
    
    // 检查任务完成情况
    checkTaskCompletion(interaction);
    
    // 限制日志条目数量
    if (log.children.length > 5) {
        log.removeChild(log.lastChild);
    }
}

/**
 * 初始化每日任务
 */
function initializeDailyTasks() {
    const tasks = [
        { icon: 'fa-hand-sparkles', text: '抚摸3次动物', count: 0, target: 3 },
        { icon: 'fa-apple-alt', text: '喂食2次动物', count: 0, target: 2 },
        { icon: 'fa-shower', text: '清洁1次动物', count: 0, target: 1 }
    ];

    localStorage.setItem('dailyTasks', JSON.stringify(tasks));
    updateTaskDisplay();
}

/**
 * 检查任务完成情况
 */
function checkTaskCompletion(interaction) {
    const tasks = JSON.parse(localStorage.getItem('dailyTasks'));
    const taskType = interaction.text;
    
    const task = tasks.find(t => t.text.includes(taskType));
    if (task && task.count < task.target) {
        task.count++;
        localStorage.setItem('dailyTasks', JSON.stringify(tasks));
        updateTaskDisplay();
    }
}

/**
 * 更新任务显示
 */
function updateTaskDisplay() {
    const tasks = JSON.parse(localStorage.getItem('dailyTasks'));
    const completedTasks = tasks.filter(task => task.count >= task.target).length;
    const tasksText = document.querySelector('.tasks-text');
    tasksText.textContent = `今日任务: ${completedTasks}/${tasks.length}`;
}

/**
 * 更新奖励进度
 */
function updateRewardProgress(amount) {
    const progressBar = document.querySelector('.progress-fill');
    const progressText = document.querySelector('.progress-text');
    const currentProgress = parseInt(progressBar.style.width) || 0;
    const newProgress = Math.min(currentProgress + amount, 100);
    
    progressBar.style.width = `${newProgress}%`;
    progressText.textContent = `${newProgress}/100`;
    
    if (newProgress >= 100) {
        showRewardNotification();
    }
}

/**
 * 显示奖励通知
 */
function showRewardNotification() {
    const notification = document.createElement('div');
    notification.className = 'reward-notification';
    notification.innerHTML = `
        <i class="fas fa-gift"></i>
        <div class="notification-content">
            <h4>恭喜！</h4>
            <p>您已达到今日互动目标</p>
            <button class="claim-btn">领取奖励</button>
        </div>
    `;
    
    document.body.appendChild(notification);
    
    notification.querySelector('.claim-btn').addEventListener('click', () => {
        notification.remove();
        resetDailyProgress();
    });
}

/**
 * 重置每日进度
 */
function resetDailyProgress() {
    const progressBar = document.querySelector('.progress-fill');
    const progressText = document.querySelector('.progress-text');
    progressBar.style.width = '0%';
    progressText.textContent = '0/100';
    initializeDailyTasks();
}

/**
 * 初始化动物成长系统
 */
function initializeGrowthSystem() {
    const growthPanel = document.createElement('div');
    growthPanel.className = 'growth-panel';
    growthPanel.innerHTML = `
        <div class="growth-header">
            <h3>动物成长系统</h3>
            <div class="growth-stats">
                <div class="total-exp">
                    <i class="fas fa-star"></i>
                    <span>总经验值: 0</span>
                </div>
                <div class="growth-level">
                    <i class="fas fa-trophy"></i>
                    <span>牧场等级: 1</span>
                </div>
            </div>
        </div>
        <div class="growth-content">
            <div class="animal-growth-cards"></div>
            <div class="achievement-section">
                <h4>牧场成就</h4>
                <div class="achievement-list"></div>
            </div>
        </div>
    `;

    document.querySelector('.interaction-panel').after(growthPanel);
    initializeGrowthCards();
    initializeAchievements();
}

/**
 * 初始化成长卡片
 */
function initializeGrowthCards() {
    const animals = document.querySelectorAll('.animal-basic');
    const cardsContainer = document.querySelector('.animal-growth-cards');
    
    animals.forEach(animal => {
        const name = animal.querySelector('h3').textContent;
        const growthData = generateGrowthData();
        
        const growthCard = document.createElement('div');
        growthCard.className = 'growth-card';
        growthCard.innerHTML = `
            <div class="growth-card-header">
                <img src="${animal.querySelector('img').src}" alt="${name}">
                <div class="growth-info">
                    <h4>${name}</h4>
                    <div class="level-badge">Level ${growthData.level}</div>
                </div>
            </div>
            <div class="growth-progress">
                <div class="exp-bar">
                    <div class="exp-fill" style="width: ${growthData.expPercentage}%"></div>
                    <span>${growthData.currentExp}/${growthData.nextLevelExp} EXP</span>
                </div>
            </div>
            <div class="growth-stats-grid">
                ${generateGrowthStats(growthData.stats)}
            </div>
            <div class="growth-milestones">
                <h5>成长里程碑</h5>
                ${generateMilestones(growthData.milestones)}
            </div>
        `;
        
        cardsContainer.appendChild(growthCard);
    });
}

/**
 * 生成成长数据
 */
function generateGrowthData() {
    const level = Math.floor(Math.random() * 5) + 1;
    const currentExp = Math.floor(Math.random() * 800) + 200;
    const nextLevelExp = 1000;
    const expPercentage = (currentExp / nextLevelExp) * 100;
    
    const stats = {
        health: Math.floor(Math.random() * 30) + 70,
        happiness: Math.floor(Math.random() * 20) + 80,
        productivity: Math.floor(Math.random() * 25) + 75,
        friendship: Math.floor(Math.random() * 35) + 65
    };
    
    const milestones = [
        { level: 2, text: '解锁特殊互动', completed: level >= 2 },
        { level: 3, text: '提升产品品质', completed: level >= 3 },
        { level: 4, text: '获得独特技能', completed: level >= 4 },
        { level: 5, text: '达到最高级别', completed: level >= 5 }
    ];
    
    return {
        level,
        currentExp,
        nextLevelExp,
        expPercentage,
        stats,
        milestones
    };
}

/**
 * 生成成长属性HTML
 */
function generateGrowthStats(stats) {
    return Object.entries(stats).map(([key, value]) => `
        <div class="stat-item">
            <div class="stat-label">${getStatLabel(key)}</div>
            <div class="stat-bar">
                <div class="stat-fill" style="width: ${value}%"></div>
                <span>${value}%</span>
            </div>
        </div>
    `).join('');
}

/**
 * 获取属性标签
 */
function getStatLabel(key) {
    const labels = {
        health: '健康度',
        happiness: '幸福度',
        productivity: '生产力',
        friendship: '友好度'
    };
    return labels[key] || key;
}

/**
 * 生成里程碑HTML
 */
function generateMilestones(milestones) {
    return milestones.map(milestone => `
        <div class="milestone-item ${milestone.completed ? 'completed' : ''}">
            <div class="milestone-icon">
                <i class="fas ${milestone.completed ? 'fa-check-circle' : 'fa-circle'}"></i>
            </div>
            <div class="milestone-info">
                <div class="milestone-level">Level ${milestone.level}</div>
                <div class="milestone-text">${milestone.text}</div>
            </div>
        </div>
    `).join('');
}

/**
 * 初始化成就系统
 */
function initializeAchievements() {
    const achievements = [
        { id: 'friend', icon: 'fa-heart', title: '动物好友', desc: '与5只动物达到最高友好度', progress: 3, total: 5 },
        { id: 'master', icon: 'fa-crown', title: '牧场大师', desc: '所有动物达到最高等级', progress: 2, total: 8 },
        { id: 'care', icon: 'fa-hand-holding-heart', title: '细心照料', desc: '连续30天照顾动物', progress: 22, total: 30 },
        { id: 'product', icon: 'fa-box', title: '优质产品', desc: '生产100个高品质产品', progress: 68, total: 100 }
    ];
    
    const achievementList = document.querySelector('.achievement-list');
    achievements.forEach(achievement => {
        const achievementCard = document.createElement('div');
        achievementCard.className = 'achievement-card';
        achievementCard.innerHTML = `
            <div class="achievement-icon">
                <i class="fas ${achievement.icon}"></i>
            </div>
            <div class="achievement-info">
                <h5>${achievement.title}</h5>
                <p>${achievement.desc}</p>
                <div class="achievement-progress">
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: ${(achievement.progress / achievement.total) * 100}%"></div>
                    </div>
                    <span class="progress-text">${achievement.progress}/${achievement.total}</span>
                </div>
            </div>
        `;
        
        achievementList.appendChild(achievementCard);
    });
}

/**
 * 初始化动物技能系统
 */
function initializeSkillSystem() {
    const skillPanel = document.createElement('div');
    skillPanel.className = 'skill-panel';
    skillPanel.innerHTML = `
        <div class="skill-header">
            <h3>动物技能系统</h3>
            <div class="skill-points">
                <i class="fas fa-brain"></i>
                <span>可用技能点: <span class="points-value">3</span></span>
            </div>
        </div>
        <div class="skill-content">
            <div class="skill-trees"></div>
            <div class="special-events">
                <h4>特殊事件</h4>
                <div class="event-list"></div>
            </div>
        </div>
    `;

    document.querySelector('.growth-panel').after(skillPanel);
    initializeSkillTrees();
    initializeSpecialEvents();
}

/**
 * 初始化技能树
 */
function initializeSkillTrees() {
    const animals = document.querySelectorAll('.animal-basic');
    const skillTreesContainer = document.querySelector('.skill-trees');
    
    animals.forEach(animal => {
        const name = animal.querySelector('h3').textContent;
        const skillTree = createSkillTree(name);
        skillTreesContainer.appendChild(skillTree);
    });
}

/**
 * 创建技能树
 */
function createSkillTree(animalName) {
    const skillTree = document.createElement('div');
    skillTree.className = 'skill-tree';
    
    const skills = getAnimalSkills(animalName);
    
    skillTree.innerHTML = `
        <div class="skill-tree-header">
            <h4>${animalName}的技能树</h4>
            <div class="skill-category-tabs">
                <button class="category-tab active" data-category="basic">基础技能</button>
                <button class="category-tab" data-category="special">特殊技能</button>
                <button class="category-tab" data-category="ultimate">终极技能</button>
            </div>
        </div>
        <div class="skill-grid">
            ${generateSkillGrid(skills)}
        </div>
    `;
    
    // 添加技能点击事件
    skillTree.querySelectorAll('.skill-node').forEach(node => {
        node.addEventListener('click', () => upgradeSkill(node));
    });
    
    // 添加分类切换事件
    skillTree.querySelectorAll('.category-tab').forEach(tab => {
        tab.addEventListener('click', () => switchSkillCategory(tab, skillTree));
    });
    
    return skillTree;
}

/**
 * 获取动物技能配置
 */
function getAnimalSkills(animalName) {
    const skillConfigs = {
        '鸡': {
            basic: [
                { id: 'speed', name: '快速成长', level: 0, maxLevel: 3, desc: '减少15%成长时间' },
                { id: 'quality', name: '优质产出', level: 0, maxLevel: 3, desc: '提高20%产品品质' }
            ],
            special: [
                { id: 'double', name: '双倍产出', level: 0, maxLevel: 2, desc: '10%概率双倍产出' },
                { id: 'happy', name: '愉悦之心', level: 0, maxLevel: 2, desc: '提高周围动物心情' }
            ],
            ultimate: [
                { id: 'golden', name: '金蛋技能', level: 0, maxLevel: 1, desc: '稀有概率产出金蛋' }
            ]
        }
        // 添加其他动物的技能配置...
    };
    
    return skillConfigs[animalName] || {};
}

/**
 * 生成技能网格HTML
 */
function generateSkillGrid(skills) {
    return Object.entries(skills).map(([category, categorySkills]) => `
        <div class="skill-category ${category}" ${category !== 'basic' ? 'style="display: none;"' : ''}>
            ${categorySkills.map(skill => `
                <div class="skill-node" data-skill-id="${skill.id}" data-level="${skill.level}" data-max-level="${skill.maxLevel}">
                    <div class="skill-icon">
                        <i class="fas ${getSkillIcon(skill.id)}"></i>
                        <div class="skill-level">${skill.level}/${skill.maxLevel}</div>
                    </div>
                    <div class="skill-info">
                        <h5>${skill.name}</h5>
                        <p>${skill.desc}</p>
                    </div>
                    <div class="upgrade-btn ${skill.level >= skill.maxLevel ? 'maxed' : ''}">
                        ${skill.level >= skill.maxLevel ? '已满级' : '升级'}
                    </div>
                </div>
            `).join('')}
        </div>
    `).join('');
}

/**
 * 获取技能图标
 */
function getSkillIcon(skillId) {
    const iconMap = {
        speed: 'fa-bolt',
        quality: 'fa-star',
        double: 'fa-clone',
        happy: 'fa-heart',
        golden: 'fa-egg'
    };
    return iconMap[skillId] || 'fa-star';
}

/**
 * 切换技能分类
 */
function switchSkillCategory(tab, skillTree) {
    const category = tab.dataset.category;
    
    // 更新标签状态
    skillTree.querySelectorAll('.category-tab').forEach(t => t.classList.remove('active'));
    tab.classList.add('active');
    
    // 显示对应分类的技能
    skillTree.querySelectorAll('.skill-category').forEach(cat => {
        cat.style.display = cat.classList.contains(category) ? 'grid' : 'none';
    });
}

/**
 * 升级技能
 */
function upgradeSkill(skillNode) {
    const pointsElement = document.querySelector('.points-value');
    const availablePoints = parseInt(pointsElement.textContent);
    
    const currentLevel = parseInt(skillNode.dataset.level);
    const maxLevel = parseInt(skillNode.dataset.maxLevel);
    
    if (currentLevel < maxLevel && availablePoints > 0) {
        // 更新技能等级
        skillNode.dataset.level = currentLevel + 1;
        skillNode.querySelector('.skill-level').textContent = `${currentLevel + 1}/${maxLevel}`;
        
        // 更新技能点
        pointsElement.textContent = availablePoints - 1;
        
        // 检查是否达到最大等级
        if (currentLevel + 1 >= maxLevel) {
            skillNode.querySelector('.upgrade-btn').className = 'upgrade-btn maxed';
            skillNode.querySelector('.upgrade-btn').textContent = '已满级';
        }
        
        // 显示升级效果
        showUpgradeEffect(skillNode);
        
        // 触发特殊事件检查
        checkSpecialEventTrigger(skillNode);
    }
}

/**
 * 显示升级效果
 */
function showUpgradeEffect(skillNode) {
    const effect = document.createElement('div');
    effect.className = 'upgrade-effect';
    effect.innerHTML = '<i class="fas fa-level-up-alt"></i>';
    
    skillNode.appendChild(effect);
    
    setTimeout(() => effect.remove(), 1000);
}

/**
 * 初始化特殊事件系统
 */
function initializeSpecialEvents() {
    const eventList = document.querySelector('.event-list');
    const events = [
        { id: 'festival', title: '牧场节日', desc: '举办动物节日，所有动物心情值提升', time: '3天后' },
        { id: 'visitor', title: '特殊访客', desc: '神秘访客带来稀有物品交换机会', time: '今天' },
        { id: 'weather', title: '黄金天气', desc: '完美天气使动物产出翻倍', time: '明天' }
    ];
    
    events.forEach(event => {
        const eventCard = document.createElement('div');
        eventCard.className = 'event-card';
        eventCard.innerHTML = `
            <div class="event-icon">
                <i class="fas ${getEventIcon(event.id)}"></i>
            </div>
            <div class="event-info">
                <h5>${event.title}</h5>
                <p>${event.desc}</p>
                <div class="event-time">
                    <i class="fas fa-clock"></i>
                    <span>${event.time}</span>
                </div>
            </div>
        `;
        
        eventList.appendChild(eventCard);
    });
}

/**
 * 获取事件图标
 */
function getEventIcon(eventId) {
    const iconMap = {
        festival: 'fa-calendar-star',
        visitor: 'fa-user-crown',
        weather: 'fa-sun'
    };
    return iconMap[eventId] || 'fa-star';
}

/**
 * 检查特殊事件触发
 */
function checkSpecialEventTrigger(skillNode) {
    const skillId = skillNode.dataset.skillId;
    const currentLevel = parseInt(skillNode.dataset.level);
    
    if (currentLevel === parseInt(skillNode.dataset.maxLevel)) {
        const eventList = document.querySelector('.event-list');
        const specialEvent = document.createElement('div');
        specialEvent.className = 'event-card new';
        specialEvent.innerHTML = `
            <div class="event-icon">
                <i class="fas fa-star"></i>
            </div>
            <div class="event-info">
                <h5>技能觉醒</h5>
                <p>解锁新的特殊能力！</p>
                <div class="event-time">
                    <i class="fas fa-clock"></i>
                    <span>立即</span>
                </div>
            </div>
        `;
        
        eventList.prepend(specialEvent);
        
        // 添加动画效果
        setTimeout(() => specialEvent.classList.add('show'), 100);
    }
}

// 在页面加载完成后初始化
document.addEventListener('DOMContentLoaded', () => {
    // ... 保持现有代码 ...
    initializeProductFilter();
    initializeSeasonEffects();
    initializeMoodMonitoring();
    initializeWeatherSystem();
    initializeAnimalInteraction();
    initializeGrowthSystem();
    initializeSkillSystem();
});

// 添加滚动显示动画
document.addEventListener('DOMContentLoaded', function() {
    const scrollElements = document.querySelectorAll('.scroll-reveal');
    
    const elementInView = (el, percentageScroll = 100) => {
        const elementTop = el.getBoundingClientRect().top;
        return (
            elementTop <= 
            ((window.innerHeight || document.documentElement.clientHeight) * (percentageScroll/100))
        );
    };
    
    const displayScrollElement = element => {
        element.classList.add('visible');
    };
    
    const handleScrollAnimation = () => {
        scrollElements.forEach((el) => {
            if (elementInView(el, 90)) {
                displayScrollElement(el);
            }
        });
    }
    
    window.addEventListener('scroll', () => {
        handleScrollAnimation();
    });
    
    // 初始检查
    handleScrollAnimation();
});

// 添加交互提示
document.querySelectorAll('.animal-basic, .product-card, .building-card').forEach(item => {
    const hint = document.createElement('div');
    hint.className = 'interactive-hint';
    hint.textContent = '点击查看详情';
    item.appendChild(hint);
});

// 优化图片加载
document.querySelectorAll('img').forEach(img => {
    img.addEventListener('load', () => {
        img.classList.add('loaded');
    });
}); 