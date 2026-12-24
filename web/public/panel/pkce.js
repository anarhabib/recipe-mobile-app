// The one-time secret of a Google sign-in (OAuth with PKCE): Supabase gets
// its hash before the sign-in and the secret itself after it.

export function base64Url(bytes) {
  return btoa(String.fromCharCode(...bytes))
    .replaceAll('+', '-')
    .replaceAll('/', '_')
    .replaceAll('=', '');
}

export function newVerifier() {
  return base64Url(crypto.getRandomValues(new Uint8Array(32)));
}

export async function challengeOf(verifier) {
  const bytes = new TextEncoder().encode(verifier);
  const hash = await crypto.subtle.digest('SHA-256', bytes);

  return base64Url(new Uint8Array(hash));
}
