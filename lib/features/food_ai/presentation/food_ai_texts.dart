import 'package:mise/core/errors/food_ai_problem.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';

/// What the user reads when the AI gave no answer.
abstract final class FoodAiTexts {
  static String title(AppLocalizations texts, FoodAiProblem problem) {
    return switch (problem) {
      .dailyLimit => texts.aiLimitTitle,
      .notFound => texts.aiNotFoundTitle,
      .busy => texts.aiBusyTitle,
      .notAllowed => texts.aiNotAllowedTitle,
      .offline => texts.aiOfflineTitle,
    };
  }

  static String text(AppLocalizations texts, FoodAiProblem problem) {
    return switch (problem) {
      .dailyLimit => texts.aiLimitText,
      .notFound => texts.aiNotFoundText,
      .busy => texts.aiBusyText,
      .notAllowed => texts.aiNotAllowedText,
      .offline => texts.aiOfflineText,
    };
  }

  /// Whether asking again now can help.
  static bool canRetry(FoodAiProblem problem) {
    return switch (problem) {
      .notFound || .busy || .offline => true,
      .dailyLimit || .notAllowed => false,
    };
  }
}
