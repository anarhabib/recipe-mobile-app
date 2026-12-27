// The app's one door to the AI. It checks the switch, the plan and the daily
// limits, asks Gemini and lets only known ids and grams through. How to set
// it up is in supabase/README.md.
import { withSupabase } from '@supabase/server';
import type { SupabaseClient } from '@supabase/supabase-js';

import { checkedAnswer } from './answers.ts';
import { loadCatalog, without } from './catalog.ts';
import { askGemini } from './gemini.ts';
import { type Kind, kindOf, languageOf } from './kinds.ts';
import { Problem, type ProblemCode } from './problem.ts';
import { questionFor } from './questions.ts';
import { readRequest } from './request.ts';

const defaultUserCap = 20;
const defaultTotalCap = 200;

export default {
  fetch: withSupabase({ auth: 'user' }, async (request, context) => {
    try {
      const userId = context.userClaims?.id;
      if (!userId) throw new Problem('off');

      return Response.json(
        await answer(request, context.supabaseAdmin, userId),
      );
    } catch (error) {
      if (error instanceof Problem) return error.toResponse();
      console.error(error);

      return new Problem('busy').toResponse();
    }
  }),
};

async function answer(
  request: Request,
  admin: SupabaseClient,
  userId: string,
): Promise<Record<string, unknown>> {
  const parameters = new URL(request.url).searchParams;
  const kind = kindOf(parameters.get('kind'));
  if (request.method !== 'POST' || kind === null) {
    throw new Problem('bad_request');
  }

  const { photo, atHomeIds, avoidIds } = await readRequest(kind, request);
  const catalog = without(await loadCatalog(admin), avoidIds);
  // Last, so a broken request doesn't use up one of the user's turns.
  await takeTurn(admin, userId, kind);

  const language = languageOf(parameters.get('language'));
  const question = questionFor(kind, catalog, language, atHomeIds);

  return checkedAnswer(kind, await askGemini(question, photo), catalog);
}

/** Counts this call, or throws why the user may not make it. */
async function takeTurn(admin: SupabaseClient, userId: string, kind: Kind) {
  const { data, error } = await admin.rpc('take_ai_turn', {
    p_user_id: userId,
    p_feature: kind,
    p_user_cap: capFrom('AI_USER_CAP', defaultUserCap),
    p_total_cap: capFrom('AI_TOTAL_CAP', defaultTotalCap),
  });
  if (error) throw error;
  if (data !== 'ok') throw new Problem(data as ProblemCode);
}

function capFrom(name: string, otherwise: number): number {
  const cap = Number.parseInt(Deno.env.get(name) ?? '', 10);

  return Number.isNaN(cap) ? otherwise : cap;
}
