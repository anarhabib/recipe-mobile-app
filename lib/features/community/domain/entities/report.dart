import 'package:mise/features/community/domain/entities/report_reason.dart';

/// What the user tells us about somebody's recipe or profile.
class Report {
  const new({
    required this.authorId,
    required this.reason,
    this.recipeId = wholeProfile,
    this.note = '',
  });

  /// The [recipeId] of a report about the profile itself.
  static const wholeProfile = '';

  /// The table `reports` has the same limit.
  static const maxNoteLength = 500;

  final String authorId;

  /// The author's own id of the recipe, without `by:`, or the
  /// `CookedPost.contentId` of a cooked photo.
  final String recipeId;
  final ReportReason reason;
  final String note;
}
