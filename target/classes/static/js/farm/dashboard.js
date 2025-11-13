document.addEventListener('DOMContentLoaded', function() {
  function drawBarChart(canvasId, labels, values, colors) {
    const canvas = document.getElementById(canvasId);
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    const w = canvas.width, h = canvas.height;
    ctx.clearRect(0,0,w,h);
    const max = Math.max(...values, 1);
    const barWidth = Math.floor(w / (values.length * 2));
    const gap = barWidth;
    ctx.font = '12px sans-serif';
    values.forEach((v, i) => {
      const x = gap + i * (barWidth + gap);
      const barHeight = Math.round((v / max) * (h - 40));
      const y = h - barHeight - 20;
      ctx.fillStyle = colors[i] || '#4CAF50';
      ctx.fillRect(x, y, barWidth, barHeight);
      ctx.fillStyle = '#333';
      ctx.fillText(String(v), x, y - 5);
      ctx.fillText(labels[i], x, h - 5);
    });
  }

  function drawLineChart(canvasId, points, color) {
    const canvas = document.getElementById(canvasId);
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    const w = canvas.width, h = canvas.height;
    ctx.clearRect(0,0,w,h);
    const maxY = Math.max(...points, 1);
    const stepX = w / (points.length - 1);
    ctx.strokeStyle = color || '#2196F3';
    ctx.lineWidth = 2;
    ctx.beginPath();
    points.forEach((v, i) => {
      const x = i * stepX;
      const y = h - Math.round((v / maxY) * (h - 20)) - 10;
      if (i === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
    });
    ctx.stroke();
  }

  const crops = Number(document.querySelector('.stat-card .stat-value')?.textContent || '0');
  const animals = Number(document.querySelectorAll('.stat-card .stat-value')[1]?.textContent || '0');
  drawBarChart('farmCountChart', ['作物','动物'], [crops, animals], ['#4CAF50','#FF9800']);
  drawLineChart('calcTrendChart', [0, 1, 3, 5, 8, 13, 21], '#9C27B0');
});

