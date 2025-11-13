document.addEventListener('DOMContentLoaded', function() {
    // 作物数据
    const crops = {
        parsnip: {
            name: '防风草',
            seedPrice: 20,
            basePrice: 35,
            growthTime: 4,
            seasons: ['spring']
        },
        potato: {
            name: '土豆',
            seedPrice: 50,
            basePrice: 80,
            growthTime: 6,
            seasons: ['spring']
        },
        // 更多作物数据...
    };

    // 获取DOM元素
    const cropSelect = document.getElementById('cropSelect');
    const cropAmount = document.getElementById('cropAmount');
    const farmingLevel = document.getElementById('farmingLevel');
    const fertilizer = document.getElementById('fertilizer');

    // 数量增减按钮
    const btnDec = document.querySelector('.decrease');
    btnDec && btnDec.addEventListener('click', () => {
        if (cropAmount.value > 1) {
            cropAmount.value = parseInt(cropAmount.value) - 1;
            calculateProfit();
        }
    });

    const btnInc = document.querySelector('.increase');
    btnInc && btnInc.addEventListener('click', () => {
        cropAmount.value = parseInt(cropAmount.value) + 1;
        calculateProfit();
    });

    // 监听输入变化
    [cropSelect, cropAmount, farmingLevel, fertilizer]
        .filter(Boolean)
        .forEach(element => {
            element.addEventListener('change', calculateProfit);
        });

    function calculateProfit() {
        if (!cropSelect || !cropAmount || !farmingLevel || !fertilizer) return;
        const selectedCrop = crops[cropSelect.value];
        if (!selectedCrop) return;

        const amount = parseInt(cropAmount.value);
        const level = parseInt(farmingLevel.value);
        const fertilizerType = fertilizer.value;

        // 基础计算
        const baseCost = selectedCrop.seedPrice * amount;
        const baseProfit = selectedCrop.basePrice * amount;

        // 品质加成计算
        let qualityMultiplier = 1;
        switch(fertilizerType) {
            case 'basic': qualityMultiplier = 1.1; break;
            case 'quality': qualityMultiplier = 1.2; break;
            case 'deluxe': qualityMultiplier = 1.3; break;
        }

        // 等级加成
        const levelBonus = 1 + (level * 0.02);

        // 最终计算
        const expectedProfit = baseProfit * qualityMultiplier * levelBonus;
        const roi = ((expectedProfit - baseCost) / baseCost) * 100;
        const dailyProfit = (expectedProfit - baseCost) / selectedCrop.growthTime;

        // 更新显示
        document.getElementById('baseProfit').textContent = `${Math.round(baseProfit)}金`;
        document.getElementById('expectedProfit').textContent = `${Math.round(expectedProfit)}金`;
        document.getElementById('roi').textContent = `${Math.round(roi)}%`;
        document.getElementById('seedCost').textContent = `${baseCost}金`;
        document.getElementById('growthTime').textContent = `${selectedCrop.growthTime}天`;
        document.getElementById('dailyProfit').textContent = `${Math.round(dailyProfit)}金`;
    }
});