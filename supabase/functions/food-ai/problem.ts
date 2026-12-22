/** Why there is no answer. The app turns the code into a text, so a code
 * never changes its meaning. */
export type ProblemCode =
  | 'off'
  | 'needs_plus'
  | 'daily_limit'
  | 'busy'
  | 'bad_request'
  | 'not_found';

const statuses: Record<ProblemCode, number> = {
  off: 403,
  needs_plus: 403,
  daily_limit: 429,
  busy: 503,
  bad_request: 400,
  not_found: 422,
};

export class Problem extends Error {
  constructor(readonly code: ProblemCode) {
    super(code);
  }

  toResponse(): Response {
    return Response.json({ error: this.code }, {
      status: statuses[this.code],
    });
  }
}
