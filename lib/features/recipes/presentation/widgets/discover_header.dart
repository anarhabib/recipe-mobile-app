import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/nush_badge.dart';
import 'package:mise/core/widgets/rise_in.dart';

/// The top of Discover: the greeting with the small logo, and the
/// two-weight headline.
///
/// The design greets the user by name, with an avatar and a bell. Those wait
/// for accounts and notifications.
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
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            RiseIn(
              child: Text(
                texts.discoverGreeting,
                style: AppTypography.labelStrong,
              ),
            ),
            const NushBadge(),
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
