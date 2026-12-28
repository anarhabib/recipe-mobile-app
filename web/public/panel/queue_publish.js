// Publishing: every approved recipe goes to the app together, when the admin
// says so.
import { call, uploadPhoto } from './api.js';
import { button, confirmed, el } from './dom.js';
import { photoFiles } from './photo_files.js';

const reasons = {
  photo_missing: 'şəkil internetdən yüklənmədi',
  photo_too_big: 'şəkil çox böyükdür',
  exists: 'bu adla resept artıq tətbiqdə var',
  no_photo: 'şəkil serverə yazılmadı',
  incomplete: 'məlumat natamamdır',
  license: 'şəklin lisenziyası uyğun deyil',
};

let isRunning = false;
let report = [];

export function reasonOf(error) {
  const code = Object.keys(reasons).find((name) => error.message.includes(name));

  return reasons[code] ?? 'alınmadı, bir az sonra yenidən cəhd et';
}

/** Makes both sizes of a recipe's photo and puts them where the app looks. */
export async function putPhotos(id, address) {
  const { full, card } = await photoFiles(address);

  await uploadPhoto(`catalog-photos/card/${id}.jpg`, card);
  await uploadPhoto(`catalog-photos/full/${id}.jpg`, full);
}

async function publishOne(id) {
  const item = await call('admin_queue_item', { p_id: id });
  const address = item.payload.photo?.url;
  if (address) await putPhotos(id, address);

  await call('admin_publish', { p_id: id });
}

async function publishAll(items, show) {
  const failed = [];
  for (const [index, item] of items.entries()) {
    show(`Dərc edilir: ${index + 1} / ${items.length}. Səhifəni bağlama.`);
    try {
      await publishOne(item.id);
    } catch (error) {
      console.error(error);
      failed.push(`${item.title ?? item.id}: ${reasonOf(error)}`);
    }
  }
  const done = items.length - failed.length;

  return [`${done} resept dərc edildi.`, ...failed];
}

function start(items, status, reload) {
  return async (event) => {
    const question = `${items.length} resept dərc olunsun? Onları tətbiqdə hamı görəcək.`;
    if (isRunning || !(await confirmed(question, 'Dərc et'))) return;

    isRunning = true;
    event.target.disabled = true;
    report = await publishAll(items, (text) => (status.textContent = text));
    isRunning = false;
    await reload();
  };
}

/** The button above the approved list, and what the last press did. */
export function publishBar(items, reload) {
  if (!items.length && !report.length) return null;

  const status = el('p', { className: 'report' }, report.join('\n'));
  if (!items.length) return el('section', { className: 'card' }, status);

  const publish = button(`Dərc et (${items.length})`, start(items, status, reload), true);
  publish.disabled = isRunning;

  return el('section', { className: 'card publish' }, publish, status);
}
