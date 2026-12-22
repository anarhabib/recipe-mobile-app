import { encodeBase64 } from '@std/encoding/base64';

import { Problem } from './problem.ts';
import type { Question } from './questions.ts';

const address = 'https://generativelanguage.googleapis.com/v1beta/models';
const timeout = 25_000;

/** The best one first. Each has its own free quota, so when the first is used
 * up, the next one answers. */
const defaultModels = 'gemini-3.8-flash,gemini-3.5-flash-lite';

/** Asks Gemini and gives its JSON answer. The photo is only passed on: it is
 * never saved or logged. */
export async function askGemini(
  question: Question,
  photo: Uint8Array | null,
): Promise<unknown> {
  const key = Deno.env.get('GEMINI_API_KEY');
  if (!key) {
    console.error('GEMINI_API_KEY is not set');
    throw new Problem('busy');
  }

  const body = JSON.stringify(requestOf(question, photo));
  const models = (Deno.env.get('GEMINI_MODELS') ?? defaultModels).split(',');
  for (const model of models) {
    const answer = await askModel(model.trim(), key, body);
    if (answer !== null) return answer;
  }

  throw new Problem('busy');
}

function requestOf(question: Question, photo: Uint8Array | null) {
  const picture = photo === null ? [] : [{
    inlineData: { mimeType: 'image/jpeg', data: encodeBase64(photo) },
  }];

  return {
    contents: [{ parts: [...picture, { text: question.text }] }],
    generationConfig: {
      responseFormat: {
        text: { mimeType: 'APPLICATION_JSON', schema: question.schema },
      },
    },
  };
}

/** Null when this model can't answer now. The log says why. */
async function askModel(
  model: string,
  key: string,
  body: string,
): Promise<unknown> {
  try {
    const response = await fetch(`${address}/${model}:generateContent`, {
      method: 'POST',
      headers: { 'content-type': 'application/json', 'x-goog-api-key': key },
      body,
      signal: AbortSignal.timeout(timeout),
    });
    if (!response.ok) {
      const reason = (await response.text()).slice(0, 500);
      console.error(`${model}: ${response.status} ${reason}`);

      return null;
    }

    return JSON.parse(textIn(await response.json()));
  } catch (error) {
    console.error(`${model}: ${error}`);

    return null;
  }
}

/** The answer's text, without the parts where the model thinks aloud. */
function textIn(
  answer: {
    candidates?: {
      content?: { parts?: { text?: string; thought?: boolean }[] };
    }[];
  },
): string {
  const parts = answer.candidates?.[0]?.content?.parts ?? [];

  return parts
    .filter((part) => !part.thought)
    .map((part) => part.text ?? '')
    .join('');
}
