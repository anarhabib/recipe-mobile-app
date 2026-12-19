import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_main_button.dart';

/// Explains why the timer needs one more permission, before the phone's
/// settings open. Gives true when the user wants to allow it.
Future<bool> showExactAlarmSheet(BuildContext context) async {
  final isAllowed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.inverseSurface,
    shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheet),
    sheetAnimationStyle: AnimationStyle(
      duration: ReducedMotion.duration(context, AppDurations.orderSheetEnter),
      reverseDuration: ReducedMotion.duration(
        context,
        AppDurations.orderSheetExit,
      ),
      curve: AppCurves.smoothOut,
    ),
    builder: (_) => const ExactAlarmSheet(),
  );

  return isAllowed ?? false;
}

/// The sheet's content: a question, the reason and two buttons.
class ExactAlarmSheet extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final white = Theme.of(context).colorScheme.onInverseSurface;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSideWide,
        AppSpacing.screenSideWide,
        AppSpacing.screenSideWide,
        AppSpacing.screenSideWide + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap12,
        children: [
          Text(
            texts.cookExactTitle,
            style: AppTypography.h2.copyWith(color: white),
          ),
          Text(
            texts.cookExactText,
            style: AppTypography.body.copyWith(color: white),
          ),
          Padding(
            padding: const .only(top: AppSpacing.gap10),
            child: CookMainButton(
              label: texts.cookExactAllow,
              icon: Icons.arrow_forward_rounded,
              onTap: () => Navigator.of(context).pop(true),
            ),
          ),
          Pressable(
            onTap: () => Navigator.of(context).pop(false),
            child: SizedBox(
              height: AppSpacing.tapTarget,
              child: Center(
                child: Text(
                  texts.cookExactLater,
                  style: AppTypography.labelStrong.copyWith(color: white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
