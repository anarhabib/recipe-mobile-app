// The photo of a recipe: a file or an address, who took it and its license.
import { el } from './dom.js';
import { field } from './queue_fields.js';
import { photoUpload } from './queue_photo_upload.js';

/** Our own photos need no license and no link. */
function ownTick(photo, redraw) {
  const box = el('input', {
    type: 'checkbox',
    checked: photo.own ?? false,
    onchange: () => {
      photo.own = box.checked;
      if (box.checked) photo.author ||= 'Nush';
      redraw();
    },
  });

  return el('label', { className: 'tick' }, box, 'Öz çəkdiyimiz şəkildir');
}

export function photoFields(payload, redraw) {
  const { photo } = payload;
  const credit = photo.own
    ? []
    : [
        field('Müəllif', photo, 'author'),
        field('Şəkildə nə dəyişdirilib', photo, 'changes'),
        field('Lisenziya', photo, 'license'),
        field('Orijinal link (https)', photo, 'source_url'),
      ];

  return [
    photoUpload(payload, redraw),
    ownTick(photo, redraw),
    field('Şəklin ünvanı (https)', photo, 'url'),
    ...credit,
  ];
}
