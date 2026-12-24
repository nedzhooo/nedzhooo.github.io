import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm';

// Publishable key: предназначен е за използване в браузъра.
// Достъпът до данните се контролира от RLS политиките в Supabase.
const SUPABASE_URL = 'https://nvvatnxfweytzafaovqn.supabase.co';
const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_ORsqz6yoBFl9PY2XylvJow_Y_37KrTR';
const supabase = createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);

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
    statusEl.textContent = 'Все още няма публикувани продукти. Разгледай нашите продуктови направления по-долу.';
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
    const { data, error } = await supabase
      .from('products')
      .select('id, name, description, sku, price, stock_quantity, image_url')
      .eq('is_active', true)
      .order('created_at', { ascending: false });

    if (error) throw error;
    renderProducts(data || []);
  } catch (error) {
    console.error('Supabase products error:', error);
    statusEl.textContent = 'В момента не можем да заредим каталога. Моля, опитай отново по-късно.';
  }
}

loadProducts();
