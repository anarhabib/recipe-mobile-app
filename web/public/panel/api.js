// The database, through its functions (supabase/migrations).
import { authHeaders } from './auth.js';

const { url } = document.body.dataset;

async function post(path, body) {
  const headers = await authHeaders();
  const response = await fetch(url + path, {
    method: 'POST',
    headers: { ...headers, 'Content-Type': 'application/json' },
    body: JSON.stringify(body),
  });
  const text = await response.text();
  if (!response.ok) throw new Error(`${response.status} ${path} ${text}`);

  return text ? JSON.parse(text) : null;
}

export function call(name, args = {}) {
  return post(`/rest/v1/rpc/${name}`, args);
}

export async function flags() {
  const headers = await authHeaders();
  const response = await fetch(
    `${url}/rest/v1/feature_flags?select=key,enabled,plan_required&order=key`,
    { headers },
  );
  if (!response.ok) throw new Error(`${response.status} feature_flags`);

  return response.json();
}

/** Puts a JPEG into a bucket, over an older try with the same name. */
export async function uploadPhoto(path, photo) {
  const headers = await authHeaders();
  const response = await fetch(`${url}/storage/v1/object/${path}`, {
    method: 'POST',
    headers: { ...headers, 'Content-Type': 'image/jpeg', 'x-upsert': 'true' },
    body: photo,
  });
  if (!response.ok) {
    throw new Error(`${response.status} ${path} ${await response.text()}`);
  }
}

/** A short-lived address of a private photo, `<bucket>/<user>/<file>`. */
export async function photoUrl(path) {
  const { signedURL } = await post(`/storage/v1/object/sign/${path}`, {
    expiresIn: 600,
  });

  return `${url}/storage/v1${signedURL}`;
}

/** Every row of a table that anyone may read, such as the ingredients. */
export async function rows(table, select) {
  const all = [];
  let page;

  do {
    const headers = await authHeaders();
    const query = `select=${select}&order=id&limit=1000&offset=${all.length}`;
    const response = await fetch(`${url}/rest/v1/${table}?${query}`, {
      headers,
    });
    if (!response.ok) throw new Error(`${response.status} ${table}`);
    page = await response.json();
    all.push(...page);
  } while (page.length === 1000);

  return all;
}
