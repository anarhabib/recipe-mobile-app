import 'package:mise/core/errors/failure.dart';

/// Why the AI gave no answer, as far as the user can do something about it.
/// Screens turn each one into a text.
enum FoodAiProblem {
  /// The user's turns of today are used up.
  dailyLimit,

  /// The photo shows no food.
  notFound,

  /// The AI is overloaded or gave no useful answer. Trying again may help.
  busy,

  /// It is off, or only for Plus. The app shows no way in then, so this
  /// happens only when it was switched off a moment ago.
  notAllowed,
  offline;

  /// The value the server means with [code], which is the `ProblemCode` in
  /// `supabase/functions/food-ai/problem.ts`.
  static FoodAiProblem fromCode(Object? code) {
    return switch (code) {
      'daily_limit' => dailyLimit,
      'not_found' => notFound,
      'off' || 'needs_plus' => notAllowed,
      _ => busy,
    };
  }

  static FoodAiProblem of(Failure failure) {
    return switch (failure) {
      FoodAiFailure(:final problem) => problem,
      NetworkFailure() => offline,
      DataFailure() ||
      NotFoundFailure() ||
      AccountFailure() ||
      BadWordsFailure() => busy,
    };
  }
}
