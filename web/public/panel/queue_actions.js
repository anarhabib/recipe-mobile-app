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
  const ok = button(isPhoto ? 'Şəkli təsdiqlə' : 'Resepti təsdiqlə', approve, true);
  ok.disabled = Boolean(item[`${part}_problem`]);
  const other = isPhoto ? 'Başqa şəkil istə' : 'Düzəliş istə';

  return [
    button('Rədd et', askNote('rejected', 'Niyə rədd edilir?', 'Rədd et')),
    button(other, askNote('redo', 'Nə dəyişməlidir?', 'Göndər')),
    ok,
  ];
}
