import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/community/domain/entities/hidden_reason.dart';

/// Tells an author why others don't see what they shared.
abstract final class HiddenText {
  /// A few words for the recipe's card.
  static String short(AppLocalizations texts, HiddenReason reason) {
    return switch (reason) {
      .words => texts.hiddenWords,
      .reports => texts.hiddenReports,
      .removed => texts.hiddenRemoved,
    };
  }

  /// With what the author can do about it.
  static String long(AppLocalizations texts, HiddenReason reason) {
    return switch (reason) {
      .words => texts.hiddenWordsMore,
      .reports => texts.hiddenReportsMore,
      .removed => texts.hiddenRemovedMore,
    };
  }
}
