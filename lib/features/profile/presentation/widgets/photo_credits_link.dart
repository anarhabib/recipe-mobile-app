import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/profile/presentation/widgets/quiet_link.dart';

/// The quiet line at the bottom of Profile that opens the photo credits.
/// The licenses require the credits, but few people look for them.
class PhotoCreditsLink extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return QuietLink(
      label: AppLocalizations.of(context).profileCredits,
      onTap: onTap,
    );
  }
}
