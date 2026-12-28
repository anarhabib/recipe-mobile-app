// The two JPEGs of a dish photo, as our server keeps them.

// The same card as tool/make_photos.dart makes.
const cardSide = 720;
const cardQuality = 0.75;
const fullSide = 2048;
const fullQualities = [0.9, 0.8, 0.65, 0.5];
/** The most the `catalog-photos` bucket takes. */
export const maxBytes = 1024 * 1024;

/** The size with the long side at most `side`; a small photo stays small. */
export function sizeWithin(width, height, side) {
  const scale = Math.min(1, side / Math.max(width, height));

  return {
    width: Math.round(width * scale),
    height: Math.round(height * scale),
  };
}

function jpeg(image, side, quality) {
  const size = sizeWithin(image.width, image.height, side);
  const canvas = new OffscreenCanvas(size.width, size.height);
  const context = canvas.getContext('2d');
  context.imageSmoothingQuality = 'high';
  context.drawImage(image, 0, 0, size.width, size.height);

  return canvas.convertToBlob({ type: 'image/jpeg', quality });
}

async function fullOf(image) {
  for (const quality of fullQualities) {
    const photo = await jpeg(image, fullSide, quality);
    if (photo.size <= maxBytes) return photo;
  }

  throw new Error('photo_too_big');
}

// An <img> and not fetch: the page may show pictures from the photo sites, but
// it may send requests only to our database (_headers).
async function load(address) {
  const image = new Image();
  image.crossOrigin = 'anonymous';
  // The list already loaded this photo without asking for that permission,
  // so the browser's copy can't be used.
  const fresh = new URL(address);
  fresh.searchParams.set('publish', '1');
  image.src = fresh.href;

  try {
    await image.decode();
  } catch {
    throw new Error('photo_missing');
  }

  return image;
}

export async function photoFiles(address) {
  const image = await load(address);
  const full = await fullOf(image);
  const card = await jpeg(image, cardSide, cardQuality);

  return { full, card };
}

/** A photo picked from the computer, as a JPEG that the server takes. */
export async function photoOfFile(file) {
  return fullOf(await createImageBitmap(file));
}
