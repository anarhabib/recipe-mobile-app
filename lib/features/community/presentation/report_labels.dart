import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/community/domain/entities/report_reason.dart';

/// The names of the [ReportReason]s in the app's language.
abstract final class ReportLabels {
  static String of(AppLocalizations texts, ReportReason reason) {
    return switch (reason) {
      .notFood => texts.reportNotFood,
      .offensive => texts.reportOffensive,
      .spam => texts.reportSpam,
      .stolenPhoto => texts.reportStolenPhoto,
    };
  }
}
