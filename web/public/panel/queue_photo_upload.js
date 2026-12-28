// A photo from the computer for a waiting recipe. It gets an address on our
// server, which the draft keeps like any other photo's.
import { uploadPhoto } from './api.js';
import { el } from './dom.js';
import { photoOfFile } from './photo_files.js';

export function photoUpload(payload, redraw) {
  const status = el('p', {});
  const send = async (file) => {
    status.textContent = 'Şəkil yüklənir...';
    try {
      // A new name each time, so no browser shows an older photo.
      const path = `catalog-photos/queue/${payload.recipe.id}-${Date.now()}.jpg`;
      await uploadPhoto(path, await photoOfFile(file));
      const { url } = document.body.dataset;
      payload.photo.url = `${url}/storage/v1/object/public/${path}`;
      redraw();
    } catch (error) {
      console.error(error);
      status.textContent = 'Şəkil yüklənmədi. Başqa fayl yoxla.';
    }
  };
  const input = el('input', {
    type: 'file',
    accept: 'image/*',
    onchange: () => send(input.files[0]),
  });

  return el('div', {}, el('label', {}, 'Kompüterdən şəkil yüklə', input), status);
}
