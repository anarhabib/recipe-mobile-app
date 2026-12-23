import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';

/// Says that following, blocking or saving didn't reach the server.
void sayCommunityFailed(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.communityFailed,
    message: texts.communityFailedMore,
  );
}
