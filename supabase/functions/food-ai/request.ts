import type { Kind } from './kinds.ts';
import { Problem } from './problem.ts';

/** The app sends about 0.3 MB. */
const maxPhotoBytes = 3 * 1024 * 1024;
const maxIdsBytes = 20_000;
const maxIds = 300;
/** Never cut short in practice: a lost id could be an allergen. */
const maxAvoidIds = 1000;

export interface Asked {
  photo: Uint8Array | null;
  atHomeIds: string[];
  /** What the user can't or won't eat. */
  avoidIds: string[];
}

/** What the app sent: a JPEG for the photos, a list of ids for the idea. */
export async function readRequest(
  kind: Kind,
  request: Request,
): Promise<Asked> {
  const isPhoto = kind !== 'pantry_idea';
  const bytes = await readAtMost(
    request,
    isPhoto ? maxPhotoBytes : maxIdsBytes,
  );
  if (!isPhoto) return { photo: null, ...idsIn(bytes) };
  if (!isJpeg(bytes)) throw new Problem('bad_request');

  return { photo: bytes, atHomeIds: [], avoidIds: [] };
}

/** Stops reading as soon as it is too much. */
async function readAtMost(request: Request, limit: number) {
  const chunks: Uint8Array[] = [];
  let size = 0;

  for await (const chunk of request.body ?? []) {
    size += chunk.length;
    if (size > limit) throw new Problem('bad_request');
    chunks.push(chunk);
  }

  return new Uint8Array(await new Blob(chunks as BlobPart[]).arrayBuffer());
}

function isJpeg(bytes: Uint8Array): boolean {
  return bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff;
}

function idsIn(bytes: Uint8Array) {
  let json: unknown;
  try {
    json = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    throw new Problem('bad_request');
  }

  const sent = json as
    | { ingredient_ids?: unknown; avoid_ids?: unknown }
    | null;
  const ids = sent?.ingredient_ids;
  if (!Array.isArray(ids) || ids.length === 0) throw new Problem('bad_request');

  return {
    atHomeIds: strings(ids).slice(0, maxIds),
    avoidIds: strings(sent?.avoid_ids).slice(0, maxAvoidIds),
  };
}

function strings(value: unknown): string[] {
  const list = Array.isArray(value) ? value : [];

  return list.filter((one) => typeof one === 'string');
}
