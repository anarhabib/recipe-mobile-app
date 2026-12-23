import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/feedback_kind.dart';

part 'recipe_feedback.freezed.dart';

/// What a user thinks of a recipe. It doesn't say who sent it.
@freezed
abstract class RecipeFeedback with _$RecipeFeedback {
  const factory({
    required String recipeId,
    required FeedbackKind kind,

    /// The language the recipe was read in, so a mistake in the text can be
    /// found.
    required String languageCode,

    /// The user's own words, or empty.
    @Default('') String note,
  }) = _RecipeFeedback;

  /// The longest [note]. The database has the same limit.
  static const maxNoteLength = 500;
}
