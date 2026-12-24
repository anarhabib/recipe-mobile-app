// Signing in and staying signed in. The session lives only as long as the tab.
import { challengeOf, newVerifier } from './pkce.js';

const { url, key } = document.body.dataset;
const sessionKey = 'nush.admin.session';
const verifierKey = 'nush.admin.verifier';

export async function signIn() {
  const verifier = newVerifier();
  sessionStorage.setItem(verifierKey, verifier);

  const query = new URLSearchParams({
    provider: 'google',
    redirect_to: `${location.origin}/admin`,
    code_challenge: await challengeOf(verifier),
    code_challenge_method: 's256',
  });

  location.assign(`${url}/auth/v1/authorize?${query}`);
}

export function signOut() {
  sessionStorage.removeItem(sessionKey);
  location.assign('/admin');
}

/** Turns the `?code=` that Google sent back into a session. */
export async function finishSignIn() {
  const code = new URLSearchParams(location.search).get('code');
  const verifier = sessionStorage.getItem(verifierKey);
  if (!code || !verifier) return;

  history.replaceState(null, '', location.pathname);
  sessionStorage.removeItem(verifierKey);
  await askToken('pkce', { auth_code: code, code_verifier: verifier });
}

export function isSignedIn() {
  return sessionStorage.getItem(sessionKey) !== null;
}

/** The headers of a request by the signed-in user. */
export async function authHeaders() {
  let session = JSON.parse(sessionStorage.getItem(sessionKey));
  if (Date.now() > session.expiresAt - 60_000) {
    session = await askToken('refresh_token', {
      refresh_token: session.refreshToken,
    });
  }

  return { apikey: key, Authorization: `Bearer ${session.accessToken}` };
}

async function askToken(grant, body) {
  const response = await fetch(`${url}/auth/v1/token?grant_type=${grant}`, {
    method: 'POST',
    headers: { apikey: key, 'Content-Type': 'application/json' },
    body: JSON.stringify(body),
  });
  if (!response.ok) signOut();
  if (!response.ok) throw new Error('signed_out');

  const token = await response.json();
  const session = {
    accessToken: token.access_token,
    refreshToken: token.refresh_token,
    expiresAt: Date.now() + token.expires_in * 1000,
  };
  sessionStorage.setItem(sessionKey, JSON.stringify(session));

  return session;
}
