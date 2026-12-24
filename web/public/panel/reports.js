import { call, photoUrl } from './api.js';
import { button, confirmed, el, empty, heading } from './dom.js';

const reasons = {
  not_food: 'yemək deyil',
  offensive: 'təhqiredici',
  spam: 'spam',
  stolen_photo: 'oğurlanmış şəkil',
};

function photo(report) {
  if (!report.photo) return null;

  const image = el('img', { alt: 'Şikayət olunan şəkil' });
  photoUrl(report.photo).then(
    (address) => (image.src = address),
    () => (image.alt = 'Şəkil açılmadı'),
  );

  return image;
}

function title(report) {
  if (!report.title) {
    return report.recipe_id ? 'Resept artıq paylaşılmır' : 'Profil';
  }

  return report.recipe_id ? report.title : `Profil: ${report.title}`;
}

function details(report) {
  const why = report.reasons.map((reason) => reasons[reason]).join(', ');
  const text = [report.steps ?? []].flat();

  return el(
    'div',
    { className: 'details' },
    el('strong', {}, title(report)),
    el('small', {}, `@${report.handle} · ${report.people} nəfər: ${why}`),
    el('small', {}, report.hidden_because ? 'İndi gizlidir' : 'Hələ görünür'),
    ...(report.notes ?? []).map((note) => el('small', {}, `“${note}”`)),
    text.length
      ? el(
          'details',
          {},
          el('summary', {}, 'Mətnə bax'),
          ...text.map((line) => el('p', {}, line)),
        )
      : null,
  );
}

function card(report, reload) {
  const decide = async (stays) => {
    const question = stays
      ? 'Qalsın və hamıya yenə görünsün?'
      : 'Həmişəlik gizlədilsin?';
    if (!(await confirmed(question, stays ? 'Qalsın' : 'Gizlət'))) return;

    await reload(() =>
      call('admin_close_reports', {
        p_author_id: report.author_id,
        p_recipe_id: report.recipe_id,
        p_stays: stays,
      }),
    );
  };

  return el(
    'article',
    { className: 'card report' },
    photo(report),
    details(report),
    el(
      'div',
      { className: 'actions' },
      button('Qalsın', () => decide(true)),
      button('Gizlət', () => decide(false), true),
    ),
  );
}

export async function reportsPage(reload) {
  const reports = await call('admin_reports');

  return [
    heading(
      'Şikayətlər',
      '3 nəfər şikayət edəndə tətbiq özü gizlədir. Son qərar səndədir.',
    ),
    ...(reports.length
      ? reports.map((report) => card(report, reload))
      : [empty('Qərar gözləyən şikayət yoxdur.')]),
  ];
}
