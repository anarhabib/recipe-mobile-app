import { call, flags } from './api.js';
import { button, confirmed, el, heading, tag } from './dom.js';

const names = {
  google_sign_in: 'Google ilə giriş',
  apple_sign_in: 'Apple ilə giriş',
  community: 'İcma: dostlar və paylaşma',
  fridge_photo: 'Soyuducu şəkli (AI)',
  plate_photo: 'Boşqab şəkli (AI)',
  pantry_idea: 'Evdəkilərdən ideya (AI)',
  week_menu: 'Həftəlik menyu',
  ordering: 'Ərzaq sifarişi',
  web_links: 'Sayt linkləri',
};

function row(flag, reload) {
  const name = names[flag.key] ?? flag.key;
  const isPlus = flag.plan_required === 'plus';
  const change = async (question, enabled, plan) => {
    if (!(await confirmed(question, 'Dəyiş'))) return;

    await reload(() =>
      call('admin_set_flag', {
        p_key: flag.key,
        p_enabled: enabled,
        p_plan_required: plan,
      }),
    );
  };
  const toggle = el('button', {
    type: 'button',
    className: 'switch',
    role: 'switch',
    'aria-checked': String(flag.enabled),
    'aria-label': name,
    onclick: () =>
      change(
        `“${name}” hamı üçün ${flag.enabled ? 'bağlansın' : 'açılsın'}?`,
        !flag.enabled,
        flag.plan_required,
      ),
  });
  const plan = button(isPlus ? 'Plus' : 'Pulsuz', () =>
    change(
      `“${name}” ${isPlus ? 'pulsuz' : 'yalnız Plus üçün'} olsun?`,
      flag.enabled,
      isPlus ? 'free' : 'plus',
    ),
  );

  return el(
    'div',
    { className: 'row flag' },
    el('strong', {}, name),
    tag(flag.key),
    plan,
    toggle,
  );
}

export async function flagsPage(reload) {
  const all = await flags();

  return [
    heading(
      'Funksiya açarları',
      'Dəyişiklik bütün istifadəçilərə çatır. Tətbiq onu növbəti açılışda görür.',
    ),
    el('div', { className: 'card' }, ...all.map((flag) => row(flag, reload))),
  ];
}
