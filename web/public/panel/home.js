import { call } from './api.js';
import { el, heading, tag } from './dom.js';

function stat(number, label, note) {
  return el(
    'div',
    { className: 'card stat' },
    el('span', {}, label),
    el('strong', {}, String(number)),
    el('small', {}, note),
  );
}

function waiting(label, count, page) {
  return el(
    'div',
    { className: 'row' },
    el('strong', {}, label),
    tag(String(count)),
    el('a', { href: `#${page}`, className: 'open' }, 'Aç'),
  );
}

export async function homePage() {
  const data = await call('admin_overview');

  return [
    heading('Ana ekran', 'Bir baxışda nə baş verir'),
    el(
      'div',
      { className: 'stats' },
      stat(data.users, 'İstifadəçi', `son 7 gündə yeni: ${data.new_users}`),
      stat(data.reports, 'Açıq şikayət', 'qərar gözləyir'),
      stat(data.ai_today, 'AI sorğusu', 'bu gün'),
      stat(data.recipes, 'Resept', `${data.ingredients} ərzaq`),
    ),
    el(
      'div',
      { className: 'card' },
      el('h2', {}, 'Səni gözləyənlər'),
      waiting('Oxunmamış rəy', data.feedback, 'inbox'),
      waiting('Ərzaq istəyi', data.requests, 'inbox'),
      waiting('Şikayət', data.reports, 'reports'),
    ),
  ];
}
