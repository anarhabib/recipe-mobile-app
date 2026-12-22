import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The Send button of the feedback sheet. It is pale and does nothing until
/// something is picked, and while the feedback is on its way.
class FeedbackSendButton extends StatelessWidget {
  const new({required this.isEnabled, required this.onTap, super.key});

  final bool isEnabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      enabled: isEnabled,
      child: IgnorePointer(
        ignoring: !isEnabled,
        child: AnimatedOpacity(
          opacity: isEnabled ? 1 : RecipeDetailLayout.disabledOpacity,
          duration: ReducedMotion.duration(context, AppDurations.chipSelect),
          curve: AppCurves.smoothOut,
          child: WideButton(
            label: AppLocalizations.of(context).feedbackSend,
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
