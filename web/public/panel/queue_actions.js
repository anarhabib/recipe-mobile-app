// Approving, rejecting and asking for a change.
import { call } from './api.js';
import { asked, button, confirmed } from './dom.js';

export function decisions(item, part, reload) {
  const decide = (status, note = '') =>
    reload(() =>
      call('admin_queue_decide', {
        p_id: item.id,
        p_part: part,
        p_status: status,
        p_note: note,
      }),
    );
  const isPhoto = part === 'photo';
  const askNote = (status, question, action) => async () => {
    const note = await asked(question, action);
    if (note !== null) await decide(status, note);
  };
  const approve = async () => {
    const question = isPhoto ? 'Şəkil təsdiqlənsin?' : 'Resept təsdiqlənsin?';
    if (await confirmed(question, 'Təsdiqlə')) await decide('approved');
  };
  // Goes out with the app's illustration instead of a photo.
  const without = async () => {
    const question =
      'Bu resept şəkilsiz, illüstrasiya ilə dərc olunacaq. Əvvəlcə şəkil ' +
      'axtarılıb? Şəkli sonra da əlavə etmək olar.';
    if (!(await confirmed(question, 'Şəkilsiz təsdiqlə'))) return;

    await reload(async () => {
      const payload = { ...item.payload, photo: { without: true } };
      await call('admin_queue_save', { p_id: item.id, p_payload: payload });
      await call('admin_queue_decide', {
        p_id: item.id,
        p_part: 'photo',
        p_status: 'approved',
        p_note: '',
      });
    });
  };
  const hasNoPhoto = isPhoto && !item.payload.photo?.url;
  const ok = hasNoPhoto
    ? button('Şəkilsiz təsdiqlə', without, true)
    : button(isPhoto ? 'Şəkli təsdiqlə' : 'Resepti təsdiqlə', approve, true);
  if (!hasNoPhoto) ok.disabled = Boolean(item[`${part}_problem`]);
  const other = isPhoto ? 'Başqa şəkil istə' : 'Düzəliş istə';

  return [
    button('Rədd et', askNote('rejected', 'Niyə rədd edilir?', 'Rədd et')),
    button(other, askNote('redo', 'Nə dəyişməlidir?', 'Göndər')),
    ok,
  ];
}
