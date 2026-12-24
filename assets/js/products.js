// Зареждане на публичния каталог чрез Supabase REST API.
// Използва се само publishable key; достъпът се ограничава от RLS.
const SUPABASE_URL = 'https://nvvatnxfweytzafaovqn.supabase.co';
const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_ORsqz6yoBFl9PY2XylvJow_Y_37KrTR';

const year = document.getElementById('year');
if (year) year.textContent = new Date().getFullYear();

const statusEl = document.getElementById('product-status');
const gridEl = document.getElementById('product-grid');

function escapeHtml(value = '') {
  return String(value).replace(/[&<>"']/g, char => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
  })[char]);
}

function formatPrice(value, currency = 'EUR') {
  const amount = Number(value);
  if (!Number.isFinite(amount)) return 'Цена при запитване';
  return new Intl.NumberFormat('bg-BG', {
    style: 'currency',
    currency: /^[A-Z]{3}$/.test(currency) ? currency : 'EUR'
  }).format(amount);
}

function renderProducts(products) {
  if (!products.length) {
    statusEl.textContent = 'Все още няма публикувани продукти. Можеш да разгледаш продуктовите направления по-долу.';
    return;
  }

  statusEl.textContent = '';
  gridEl.innerHTML = products.map(product => {
    const name = escapeHtml(product.name || 'Продукт');
    const description = escapeHtml(product.description || 'Свържи се с нас за повече информация.');
    const sku = escapeHtml(product.sku || '');
    const image = product.image_url
      ? `<img src="${escapeHtml(product.image_url)}" alt="${name}" loading="lazy">`
      : '<div class="product-image-placeholder" aria-hidden="true">3-ND</div>';

    return `
      <article class="live-product-card">
        <div class="live-product-image">${image}</div>
        <div class="live-product-info">
          ${sku ? `<span class="live-product-sku">КОД: ${sku}</span>` : ''}
          <h3>${name}</h3>
          <p>${description}</p>
          <div class="live-product-bottom">
            <strong>${formatPrice(product.price)}</strong>
            <span>${Number(product.stock_quantity) > 0 ? 'Налично' : 'Изчерпано'}</span>
          </div>
        </div>
      </article>`;
  }).join('');
}

async function loadProducts() {
  if (!statusEl || !gridEl) return;

  try {
    const endpoint = new URL(`${SUPABASE_URL}/rest/v1/products`);
    endpoint.search = new URLSearchParams({
      select: 'id,name,description,sku,price,stock_quantity,image_url',
      is_active: 'eq.true',
      order: 'created_at.desc'
    }).toString();

    const response = await fetch(endpoint, {
      method: 'GET',
      headers: {
        apikey: SUPABASE_PUBLISHABLE_KEY,
        Authorization: `Bearer ${SUPABASE_PUBLISHABLE_KEY}`,
        Accept: 'application/json'
      }
    });

    if (!response.ok) {
      const details = await response.text();
      throw new Error(`Supabase HTTP ${response.status}: ${details.slice(0, 240)}`);
    }

    const products = await response.json();
    renderProducts(Array.isArray(products) ? products : []);
  } catch (error) {
    console.error('Supabase catalogue error:', error);
    statusEl.textContent = 'Каталогът не може да се зареди в момента. Провери връзката с базата или публичните RLS права.';
  }
}

loadProducts();
