import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/light_theme_scope.dart';
import 'package:mise/core/widgets/pressable.dart';

/// Asks before the account is deleted. Gives true when the user is sure.
Future<bool> showDeleteAccountSheet(BuildContext context) async {
  final isSure = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    // A dark sheet in both modes.
    backgroundColor: AppColors.ink,
    shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheet),
    sheetAnimationStyle: AnimationStyle(
      duration: ReducedMotion.duration(context, AppDurations.orderSheetEnter),
      reverseDuration: ReducedMotion.duration(
        context,
        AppDurations.orderSheetExit,
      ),
      curve: AppCurves.smoothOut,
    ),
    builder: (_) => const LightThemeScope(child: DeleteAccountSheet()),
  );

  return isSure ?? false;
}

/// The sheet's content: a question, what will be gone and two buttons.
class DeleteAccountSheet extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final white = colors.onInverseSurface;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.screenSideWide)
          .copyWith(bottom: AppSpacing.screenSideWide + bottom),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap12,
        children: [
          Text(
            texts.accountDeleteTitle,
            style: AppTypography.h2.copyWith(color: white),
          ),
          Text(
            texts.accountDeleteText,
            style: AppTypography.body.copyWith(color: white),
          ),
          const SizedBox(height: AppSpacing.gap6),
          _SheetButton(
            label: texts.accountDelete,
            fill: colors.surface,
            color: colors.onSurface,
            onTap: () => Navigator.of(context).pop(true),
          ),
          _SheetButton(
            label: texts.cancel,
            color: white,
            onTap: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }
}

class _SheetButton extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.onTap,
    this.fill,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  /// Null for the quieter button, which is only text.
  final Color? fill;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: fill == null ? AppSpacing.tapTarget : AppSpacing.ctaHeight,
        ),
        alignment: .center,
        decoration: BoxDecoration(color: fill, borderRadius: AppRadii.pill),
        child: Text(label, style: AppTypography.button.copyWith(color: color)),
      ),
    );
  }
}
