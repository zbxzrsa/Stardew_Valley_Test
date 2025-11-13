document.addEventListener('DOMContentLoaded', function() {
    const API = '/2025zy1/api/wiki';
    const itemsGrid = document.querySelector('.items-grid');
    const searchInput = document.querySelector('.search-bar input');
    const seasonBtns = document.querySelectorAll('.season-btn');
    const tabs = document.querySelectorAll('.wiki-tab');

    let currentCategory = 'crops';
    let allItems = [];
    const cache = new Map();

    async function fetchCategoryMembers(categoryTitle, limit = 100) {
        const key = `cm:${categoryTitle}:${limit}`;
        if (cache.has(key)) return cache.get(key);
        const url = `${API}/categorymembers?cmtitle=${encodeURIComponent(categoryTitle)}&cmlimit=${limit}`;
        const res = await fetch(url);
        const json = await res.json();
        const members = (json && json.query && json.query.categorymembers) ? json.query.categorymembers : [];
        cache.set(key, members);
        return members;
    }

    async function fetchExtract(pageId) {
        const key = `ex:${pageId}`;
        if (cache.has(key)) return cache.get(key);
        const url = `${API}/extract?pageid=${pageId}`;
        const res = await fetch(url);
        const json = await res.json();
        const pages = json && json.query && json.query.pages;
        if (!pages) { cache.set(key, ''); return ''; }
        const page = pages[pageId];
        const extract = page && page.extract ? page.extract : '';
        cache.set(key, extract);
        return extract;
    }

    async function loadCropsBySeason(season) {
        const map = {
            spring: 'Category:Spring crops',
            summer: 'Category:Summer crops',
            fall: 'Category:Fall crops',
            'year-round': 'Category:Year-round crops'
        };
        const title = map[season] || 'Category:Crops';
        const members = await fetchCategoryMembers(title, 100);
        const items = await Promise.all(members.map(async m => {
            const extract = await fetchExtract(m.pageid);
            return { id: m.pageid, title: m.title, extract };
        }));
        allItems = items;
        renderItems(items);
    }

    async function loadFish() {
        const members = await fetchCategoryMembers('Category:Fish', 100);
        const items = members.map(m => ({ id: m.pageid, title: m.title, extract: '' }));
        allItems = items;
        renderItems(items);
    }

    async function loadMinerals() {
        const members = await fetchCategoryMembers('Category:Minerals', 100);
        const items = members.map(m => ({ id: m.pageid, title: m.title, extract: '' }));
        allItems = items;
        renderItems(items);
    }

    async function loadArtifacts() {
        const members = await fetchCategoryMembers('Category:Artifacts', 100);
        const items = members.map(m => ({ id: m.pageid, title: m.title, extract: '' }));
        allItems = items;
        renderItems(items);
    }

    async function loadCooking() {
        const members = await fetchCategoryMembers('Category:Cooking', 100);
        const items = members.map(m => ({ id: m.pageid, title: m.title, extract: '' }));
        allItems = items;
        renderItems(items);
    }

    function renderItems(items) {
        if (!itemsGrid) return;
        itemsGrid.innerHTML = '';
        items.slice(0, 60).forEach(item => {
            const card = document.createElement('div');
            card.className = 'item-card';
            card.innerHTML = `
                <div class="item-image">
                    <div class="placeholder-icon"><i class="fas fa-box"></i></div>
                </div>
                <div class="item-info">
                    <h3>${item.title}</h3>
                    <div class="item-details">
                        ${item.extract ? `<p>${item.extract.substring(0, 120)}...</p>` : ''}
                    </div>
                    <button class="btn-details" data-id="${item.id}">查看详情</button>
                </div>
            `;
            itemsGrid.appendChild(card);
        });
        bindDetailButtons();
    }

    function bindDetailButtons() {
        const detailBtns = document.querySelectorAll('.btn-details');
        const modal = document.getElementById('itemModal');
        const closeModal = document.querySelector('.close-modal');
        detailBtns.forEach(btn => {
            btn.addEventListener('click', async () => {
                if (!modal) return;
                const id = btn.getAttribute('data-id');
                const item = allItems.find(i => String(i.id) === String(id));
                const extract = item && item.extract ? item.extract : await fetchExtract(id);
                const body = modal.querySelector('.modal-body .detail-info');
                if (body) {
                    body.innerHTML = `
                        <h3>${item ? item.title : '详情'}</h3>
                        <div class="detail-description">
                            <p>${extract || '暂无详情'}</p>
                        </div>
                    `;
                }
                modal.style.display = 'block';
            });
        });
        closeModal && closeModal.addEventListener('click', () => { if (modal) modal.style.display = 'none'; });
        window.addEventListener('click', (e) => { if (modal && e.target === modal) modal.style.display = 'none'; });
    }

    function applySearch(term) {
        const t = term.toLowerCase();
        const filtered = allItems.filter(i => i.title.toLowerCase().includes(t));
        renderItems(filtered);
    }

    tabs.forEach(tab => {
        tab.addEventListener('click', async () => {
            tabs.forEach(t => t.classList.remove('active'));
            tab.classList.add('active');
            currentCategory = tab.getAttribute('data-category');
            if (currentCategory === 'crops') {
                const activeSeason = document.querySelector('.season-btn.active');
                await loadCropsBySeason(activeSeason ? activeSeason.getAttribute('data-season') : 'spring');
            } else if (currentCategory === 'fish') {
                await loadFish();
            } else if (currentCategory === 'minerals') {
                await loadMinerals();
            } else if (currentCategory === 'artifacts') {
                await loadArtifacts();
            } else if (currentCategory === 'cooking') {
                await loadCooking();
            }
        });
    });

    seasonBtns.forEach(btn => {
        btn.addEventListener('click', async () => {
            seasonBtns.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            await loadCropsBySeason(btn.getAttribute('data-season'));
        });
    });

    searchInput && searchInput.addEventListener('input', (e) => {
        applySearch(e.target.value || '');
    });

    loadCropsBySeason('spring');
});
