// Adding a whole file of new recipes to the queue.
import { call } from './api.js';
import { el } from './dom.js';

let result = '';

export function upload(reload) {
  const add = async (file) => {
    try {
      const items = JSON.parse(await file.text());
      const added = await call('admin_queue_add', { p_items: items });
      const skipped = Object.keys(items).length - added;
      result = `${added} resept əlavə edildi, ${skipped} artıq növbədə idi.`;
    } catch (error) {
      console.error(error);
      result = 'Fayl yüklənmədi. Formatını yoxla.';
    }
    await reload();
  };
  const input = el('input', {
    type: 'file',
    accept: '.json,application/json',
    onchange: () => add(input.files[0]),
  });

  return el(
    'div',
    {},
    el('label', {}, 'Fayldan yüklə', input),
    el('p', {}, result),
  );
}
