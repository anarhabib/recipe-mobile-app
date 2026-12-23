import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';

/// A small cup with the number of weeks in which the goal was reached every
/// day. Nothing before the first one, on the Diary and
/// Profile.
class GoalWeeksBadge extends StatelessWidget {
  const new({required this.weeks, super.key});

  static const double _iconSize = 16;

  final int weeks;

  @override
  Widget build(BuildContext context) {
    if (weeks == 0) return const SizedBox.shrink();

    final ink = Theme.of(context).colorScheme.onSurface;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.of(context).saffron,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap10,
          vertical: AppSpacing.gap6,
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap6,
          children: [
            Icon(Icons.emoji_events_rounded, size: _iconSize, color: ink),
            Flexible(
              child: Text(
                AppLocalizations.of(context).goalWeeks(weeks),
                style: AppTypography.captionSmallStrong.copyWith(color: ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
