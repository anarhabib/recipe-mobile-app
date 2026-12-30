// Copies the photos of waiting recipes into our storage, for sites that
// don't let the admin panel copy them itself (no CORS). It takes no input:
// only addresses that an admin's queue already holds, on the hosts below.
import { createClient } from 'npm:@supabase/supabase-js@2';

const hosts = ['azcookbook.com'];
const maxBytes = 1024 * 1024;

type Row = { id: string; payload: { photo?: { url?: string } } };

async function download(address: string): Promise<Blob> {
  const answer = await fetch(address, { signal: AbortSignal.timeout(20000) });
  const type = answer.headers.get('content-type') ?? '';
  if (!answer.ok || !type.startsWith('image/jpeg')) {
    throw new Error(`photo ${answer.status} ${type}`);
  }

  const photo = await answer.blob();
  if (photo.size > maxBytes) throw new Error('photo_too_big');

  return photo;
}

function isOurs(row: Row): boolean {
  const address = URL.parse(row.payload.photo?.url ?? '');

  return address?.protocol === 'https:' && hosts.includes(address.hostname);
}

Deno.serve(async () => {
  const url = Deno.env.get('SUPABASE_URL')!;
  const client = createClient(url, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!);
  const { data, error } = await client
    .from('recipe_queue')
    .select('id, payload')
    .is('published_at', null)
    .neq('photo_status', 'approved');
  if (error) return Response.json({ error: error.message }, { status: 500 });

  const done: Record<string, string> = {};
  for (const row of (data as Row[]).filter(isOurs)) {
    try {
      // Not `<id>.jpg`: that name belongs to the published photo.
      const path = `queue/${row.id}-source.jpg`;
      const bucket = client.storage.from('catalog-photos');
      const upload = await bucket.upload(
        path,
        await download(row.payload.photo!.url!),
        { contentType: 'image/jpeg', upsert: true },
      );
      if (upload.error) throw upload.error;

      row.payload.photo!.url = bucket.getPublicUrl(path).data.publicUrl;
      const saved = await client
        .from('recipe_queue')
        .update({ payload: row.payload })
        .eq('id', row.id);
      if (saved.error) throw saved.error;

      done[row.id] = 'copied';
    } catch (problem) {
      done[row.id] = String(problem);
    }
  }

  return Response.json(done);
});
