import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/nush_badge.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_greeting.dart';

/// The top of Discover: the greeting with the small logo, and the
/// two-weight headline.
///
/// The design also has an avatar and a bell. The bell waits for
/// notifications.
class DiscoverHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap16,
      children: [
        // The badge doesn't rise: the opening lands on it.
        const Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(child: RiseIn(child: DiscoverGreeting())),
            NushBadge(),
          ],
        ),
        RiseIn(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${texts.discoverHeadlineLight}\n',
                  style: AppTypography.headlineLight,
                ),
                TextSpan(
                  text: texts.discoverHeadlineBold,
                  style: AppTypography.headlineBold,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
