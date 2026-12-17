import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Page dots: the current page is a short dark bar, the others small dots.
///
/// On Welcome they show page 1 of the onboarding. Pages 2 and 3 (diet and
/// calorie goal questions) come in a later task. [current] counts from 1.
class StepDots extends StatelessWidget {
  const new({required this.current, required this.total, super.key});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final activeColor = Theme.of(context).colorScheme.onSurface;

    return Semantics(
      label: texts.welcomeStep(current, total),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          for (var page = 1; page <= total; page++)
            Container(
              width: page == current
                  ? WelcomeLayout.stepDotActiveWidth
                  : WelcomeLayout.stepDotSize,
              height: WelcomeLayout.stepDotSize,
              decoration: BoxDecoration(
                color: page == current ? activeColor : AppColors.dotIdle,
                borderRadius: AppRadii.pill,
              ),
            ),
        ],
      ),
    );
  }
}
