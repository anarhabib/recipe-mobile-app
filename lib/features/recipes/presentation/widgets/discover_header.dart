import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';

/// The greeting and the two-weight headline at the top of Discover.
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
        DiscoverRise(
          child: Text(texts.discoverGreeting, style: AppTypography.labelStrong),
        ),
        DiscoverRise(
          delay: AppDurations.discoverHeadlineDelay,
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
