import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// "✓ Ate it" at the end of today's planned meal: writes it into the diary
/// as eaten now.
class AteItButton extends StatelessWidget {
  const new({required this.dish, required this.onTap, super.key});

  /// The dish's name, for screen readers.
  final String dish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: texts.diaryAteItLabel(dish),
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: Container(
          height: AppSpacing.minTouchTarget,
          padding: const .only(right: DiaryLayout.mealInset),
          alignment: .center,
          child: Container(
            height: DiaryLayout.ateItHeight,
            padding: const .symmetric(horizontal: AppSpacing.gap12),
            decoration: BoxDecoration(
              color: colors.inverseSurface,
              borderRadius: AppRadii.pill,
            ),
            child: Row(
              mainAxisSize: .min,
              spacing: AppSpacing.gap6,
              children: [
                Icon(
                  Icons.check_rounded,
                  size: DiaryLayout.ateItIcon,
                  color: colors.onInverseSurface,
                ),
                Text(
                  texts.diaryAteIt,
                  style: AppTypography.label.copyWith(
                    color: colors.onInverseSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
