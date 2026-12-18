import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The greeting at the top of Discover.
///
/// The design greets the user by name, with an avatar and a bell. Those wait
/// for accounts and notifications.
class DiscoverHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap6,
      children: [
        Text(texts.discoverGreeting, style: AppTypography.h1),
        Text(
          texts.discoverQuestion,
          style: AppTypography.caption.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
