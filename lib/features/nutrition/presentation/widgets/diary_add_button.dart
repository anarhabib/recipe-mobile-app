import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// The ink Add pill at the top of the Diary: 44 px tall in a 48 px tap area.
/// On a coming day it says "Plan".
class DiaryAddButton extends StatelessWidget {
  const new({required this.onTap, this.isPlanning = false, super.key});

  final VoidCallback onTap;
  final bool isPlanning;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final light = colors.onInverseSurface;
    final texts = AppLocalizations.of(context);

    return Pressable(
      onTap: onTap,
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
                BlurSwap(
                  child: Text(
                    isPlanning ? texts.diaryAddPlan : texts.diaryAdd,
                    key: ValueKey(isPlanning),
                    style: AppTypography.labelStrong.copyWith(color: light),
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
