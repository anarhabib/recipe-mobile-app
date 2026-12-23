import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_theme_scope.dart';
import 'package:nush/core/widgets/pressable.dart';

/// Asks a question on an ink sheet, such as before something is deleted.
/// Gives true for the white [mainLabel], false for the quiet [quietLabel],
/// and null when the sheet was closed.
Future<bool?> showAskSheet(
  BuildContext context, {
  required String title,
  required String text,
  required String mainLabel,
  required String quietLabel,
}) {
  return showModalBottomSheet<bool>(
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
    builder: (_) => LightThemeScope(
      child: AskSheet(
        title: title,
        text: text,
        mainLabel: mainLabel,
        quietLabel: quietLabel,
      ),
    ),
  );
}

/// The sheet's content: a question, what will happen and two buttons.
class AskSheet extends StatelessWidget {
  const new({
    required this.title,
    required this.text,
    required this.mainLabel,
    required this.quietLabel,
    super.key,
  });

  final String title;
  final String text;
  final String mainLabel;
  final String quietLabel;

  @override
  Widget build(BuildContext context) {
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
          Text(title, style: AppTypography.h2.copyWith(color: white)),
          Text(text, style: AppTypography.body.copyWith(color: white)),
          const SizedBox(height: AppSpacing.gap6),
          _SheetButton(
            label: mainLabel,
            fill: colors.surface,
            color: colors.onSurface,
            onTap: () => Navigator.of(context).pop(true),
          ),
          _SheetButton(
            label: quietLabel,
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
