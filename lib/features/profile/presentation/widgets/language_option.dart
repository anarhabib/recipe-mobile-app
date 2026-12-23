import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';

/// One language's short code, such as AZ. The text turns light as the ink
/// pill arrives behind it.
class LanguageOption extends StatelessWidget {
  const new({required this.language, required this.isSelected, super.key});

  final AppLanguage language;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(
        end: isSelected ? colors.onInverseSurface : colors.onSurface,
      ),
      duration: ReducedMotion.duration(context, AppDurations.chipSelect),
      curve: AppCurves.smoothOut,
      builder: (context, color, _) => SizedBox(
        height: AppSpacing.tapTarget,
        child: Center(
          child: Text(
            language.shortLabel,
            style: AppTypography.captionStrong.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
