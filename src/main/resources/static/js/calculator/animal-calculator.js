document.addEventListener('DOMContentLoaded', function() {
  const calcBtn = document.getElementById('calculateBtn');
  const resultsSection = document.getElementById('resultsSection');

  function val(id) { const el = document.getElementById(id); return el ? el.value : ''; }
  function num(id) { return Number(val(id) || 0); }

  function drawPie(canvasId, segments) {
    const canvas = document.getElementById(canvasId);
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    const w = canvas.width, h = canvas.height, cx = w/2, cy = h/2, r = Math.min(w,h)/2 - 10;
    const total = segments.reduce((s, seg) => s + seg.value, 0) || 1;
    let start = -Math.PI/2;
    segments.forEach(seg => {
      const angle = (seg.value/total) * Math.PI*2;
      ctx.beginPath(); ctx.moveTo(cx,cy);
      ctx.fillStyle = seg.color; ctx.arc(cx,cy,r,start,start+angle); ctx.fill();
      start += angle;
    });
    ctx.fillStyle = '#333'; ctx.font = '12px sans-serif';
    let y = 14; segments.forEach(seg => { ctx.fillText(`${seg.label}: ${seg.value}`, 10, y); y += 16; });
  }

  function format(n) { return Math.round(n * 100) / 100; }

  calcBtn && calcBtn.addEventListener('click', function() {
    const qty = num('animalQuantity');
    const happiness = num('happinessLevel');
    const days = num('farmingDays');
    const autoFeeder = document.getElementById('autoFeeder')?.checked;
    const heater = document.getElementById('heater')?.checked;

    const buyPrice = Number(document.getElementById('animalBuyPrice')?.textContent || 0);
    const productPrice = Number(document.getElementById('animalProductPrice')?.textContent || 0);
    const baseFreq = 0.8; // 基础产出频率
    const happinessMul = 0.5 + happiness / 100; // 0.5 - 1.5
    const productionDays = Math.round(days * (0.7 + (happiness/100)*0.3));

    const dailyFeedCostPer = 5 + (autoFeeder ? 0.5 : 0) + (heater ? 0.5 : 0);
    const totalFeed = dailyFeedCostPer * qty * days;

    const purchaseCost = buyPrice * qty;
    const equipmentCost = (autoFeeder ? 1000 : 0) + (heater ? 2000 : 0);
    const totalCost = purchaseCost + equipmentCost + totalFeed;

    const adjustedRate = baseFreq * happinessMul;
    const totalProducts = adjustedRate * productionDays * qty;
    const income = productPrice * totalProducts;
    const netProfit = income - totalCost;
    const dailyProfit = days > 0 ? netProfit / days : 0;
    const roi = totalCost > 0 ? (netProfit / totalCost) * 100 : 0;

    document.getElementById('totalProfit').textContent = format(netProfit);
    document.getElementById('dailyProfit').textContent = format(dailyProfit);
    document.getElementById('roi').textContent = format(roi);
    resultsSection && (resultsSection.style.display = 'block');

    drawPie('animalProfitChart', [
      { label:'购买成本', value: format(purchaseCost), color:'#FF7043' },
      { label:'设备成本', value: format(equipmentCost), color:'#FFA726' },
      { label:'饲料成本', value: format(totalFeed), color:'#FFCA28' },
      { label:'产品收入', value: format(income), color:'#66BB6A' }
    ]);
  });
});

