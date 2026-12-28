// A recipe that went out with the illustration gets its photo here.
import { call } from './api.js';
import { button, confirmed, el } from './dom.js';
import { photoFields } from './queue_photo_fields.js';
import { putPhotos, reasonOf } from './queue_publish.js';

export function addPhoto(item, reload) {
  const draft = structuredClone(item.payload);
  draft.photo = { ...draft.photo, without: false };
  const failed = el('p', { className: 'problem' });
  const send = async () => {
    const question = 'Şəkil tətbiqə əlavə olunsun? Onu hamı görəcək.';
    if (!(await confirmed(question, 'Əlavə et'))) return;

    try {
      await putPhotos(item.id, draft.photo.url);
      await call('admin_add_photo', { p_id: item.id, p_photo: draft.photo });
      await reload();
    } catch (error) {
      console.error(error);
      failed.textContent = `Əlavə olunmadı: ${reasonOf(error)}.`;
    }
  };
  const box = el('section', { className: 'card fields' });
  const redraw = () =>
    box.replaceChildren(
      el('h2', {}, 'Şəkil əlavə et'),
      ...photoFields(draft, redraw),
      failed,
      button('Şəkli tətbiqə əlavə et', send, true),
    );
  redraw();

  return box;
}
