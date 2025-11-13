document.addEventListener('DOMContentLoaded', function() {
  const calcBtn = document.getElementById('calculateBtn');
  const saveBtn = document.getElementById('saveResultBtn');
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
    const quantity = num('quantity');
    const seedPrice = Number(document.getElementById('cropSeedPrice')?.textContent || 0);
    const sellPrice = Number(document.getElementById('cropPrice')?.textContent || 0);
    const days = num('days');
    const fertilizer = val('fertilizer');

    const fertilizerCostMap = { none:0, basic:10, quality:20, deluxe:40, speed:30, 'deluxe-speed':60 };
    const fertilizerCost = fertilizerCostMap[fertilizer] || 0;
    const totalSeedCost = seedPrice * quantity;
    const totalFertilizerCost = fertilizerCost * quantity;
    const totalCost = totalSeedCost + totalFertilizerCost;

    const yieldPerCrop = 1; // 简化模型
    const totalYield = yieldPerCrop * quantity;
    const totalIncome = sellPrice * totalYield;
    const netProfit = totalIncome - totalCost;
    const dailyProfit = days > 0 ? netProfit / days : 0;
    const roi = totalCost > 0 ? (netProfit / totalCost) * 100 : 0;

    document.getElementById('totalProfit').textContent = format(netProfit);
    document.getElementById('dailyProfit').textContent = format(dailyProfit);
    document.getElementById('roi').textContent = format(roi);
    resultsSection && (resultsSection.style.display = 'block');

    drawPie('cropProfitChart', [
      { label:'种子成本', value: format(totalSeedCost), color:'#FF7043' },
      { label:'肥料成本', value: format(totalFertilizerCost), color:'#FFA726' },
      { label:'产品收入', value: format(totalIncome), color:'#66BB6A' }
    ]);
  });
});

