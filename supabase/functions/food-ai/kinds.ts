/** What the app can ask for. The value is also the key of the feature's
 * switch in `feature_flags` and of its counter in `usage_counters`. */
export type Kind = 'plate_photo' | 'fridge_photo' | 'pantry_idea';

const kinds: readonly string[] = ['plate_photo', 'fridge_photo', 'pantry_idea'];

export function kindOf(text: string | null): Kind | null {
  return text !== null && kinds.includes(text) ? (text as Kind) : null;
}

/** The language the AI writes names and steps in. */
export type Language = 'az' | 'ru' | 'en';

export function languageOf(text: string | null): Language {
  return text === 'ru' || text === 'en' ? text : 'az';
}
