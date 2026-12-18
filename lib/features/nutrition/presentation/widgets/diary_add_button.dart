import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// The ink Add pill at the top of the Diary: 44 px tall in a 48 px tap area.
class DiaryAddButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final light = colors.onInverseSurface;

    return Pressable(
      onTap: onTap,
      pressedScale: 0.95,
      child: SizedBox(
        height: AppSpacing.tapTarget,
        child: Center(
          widthFactor: 1,
          child: Container(
            height: DiaryLayout.addHeight,
            padding: const .symmetric(horizontal: AppSpacing.gap16),
            decoration: BoxDecoration(
              color: colors.inverseSurface,
              borderRadius: AppRadii.pill,
            ),
            child: Row(
              mainAxisSize: .min,
              spacing: AppSpacing.gap6,
              children: [
                Icon(
                  Icons.add_rounded,
                  size: DiaryLayout.addIcon,
                  color: light,
                ),
                Text(
                  AppLocalizations.of(context).diaryAdd,
                  style: AppTypography.labelStrong.copyWith(color: light),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
