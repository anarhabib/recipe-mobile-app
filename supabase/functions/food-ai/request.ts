import { Problem } from './problem.ts';

/** The app sends about 0.3 MB. */
const maxPhotoBytes = 3 * 1024 * 1024;

/** What the app sent: a JPEG. Stops reading as soon as it is too much. */
export async function readPhoto(request: Request): Promise<Uint8Array> {
  const chunks: Uint8Array[] = [];
  let size = 0;

  for await (const chunk of request.body ?? []) {
    size += chunk.length;
    if (size > maxPhotoBytes) throw new Problem('bad_request');
    chunks.push(chunk);
  }

  const blob = new Blob(chunks as BlobPart[]);
  const bytes = new Uint8Array(await blob.arrayBuffer());
  if (!isJpeg(bytes)) throw new Problem('bad_request');

  return bytes;
}

function isJpeg(bytes: Uint8Array): boolean {
  return bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff;
}
