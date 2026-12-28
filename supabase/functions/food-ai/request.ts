import { decodeBase64 } from '@std/encoding/base64';

import { Problem } from './problem.ts';

/** The app sends about 0.3 MB. */
const maxPhotoBytes = 3 * 1024 * 1024;

const maxNoteLength = 300;
const maxFixLines = 15;

/** What the user wrote to correct an answer, and what that answer said. */
export interface Fix {
  note: string;
  lines: { ingredient_id: string; grams: number }[];
}

export interface Asked {
  photo: Uint8Array;
  fix?: Fix;
}

/** What the app sent: a JPEG, or for a correction JSON with the JPEG in it. */
export async function readAsked(request: Request): Promise<Asked> {
  const type = request.headers.get('content-type') ?? '';
  if (!type.includes('application/json')) {
    return { photo: asJpeg(await readBytes(request, maxPhotoBytes)) };
  }

  // Base64 makes the photo a third longer.
  const bytes = await readBytes(request, maxPhotoBytes * 1.4);

  return correction(new TextDecoder().decode(bytes));
}

function correction(text: string): Asked {
  try {
    const { photo, note, lines } = JSON.parse(text);
    const said = String(note ?? '').trim().slice(0, maxNoteLength);
    if (said === '') throw new Problem('bad_request');

    return {
      photo: asJpeg(decodeBase64(String(photo))),
      fix: { note: said, lines: fixLines(lines) },
    };
  } catch {
    throw new Problem('bad_request');
  }
}

function fixLines(value: unknown): Fix['lines'] {
  return (Array.isArray(value) ? value : []).slice(0, maxFixLines).map(
    (line) => ({
      ingredient_id: String(line?.ingredient_id),
      grams: Math.round(Number(line?.grams) || 0),
    }),
  );
}

/** Stops reading as soon as it is too much. */
async function readBytes(
  request: Request,
  most: number,
): Promise<Uint8Array> {
  const chunks: Uint8Array[] = [];
  let size = 0;

  for await (const chunk of request.body ?? []) {
    size += chunk.length;
    if (size > most) throw new Problem('bad_request');
    chunks.push(chunk);
  }

  const blob = new Blob(chunks as BlobPart[]);

  return new Uint8Array(await blob.arrayBuffer());
}

function asJpeg(bytes: Uint8Array): Uint8Array {
  const isJpeg = bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff;
  if (!isJpeg || bytes.length > maxPhotoBytes) {
    throw new Problem('bad_request');
  }

  return bytes;
}
