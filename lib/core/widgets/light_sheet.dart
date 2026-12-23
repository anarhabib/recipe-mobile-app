import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Opens [sheet] from below on the light background (smoothOut, no
/// spring), like the own meal and plan sheets. Gives what the sheet pops
/// with. With [isOverTabs] it also covers the tab bar, for a tall sheet with
/// a button at its bottom.
Future<T?> showLightSheet<T>(
  BuildContext context,
  Widget sheet, {
  bool isOverTabs = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: isOverTabs,
    useSafeArea: true,
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheet),
    sheetAnimationStyle: AnimationStyle(
      duration: ReducedMotion.duration(context, AppDurations.orderSheetEnter),
      reverseDuration: ReducedMotion.duration(
        context,
        AppDurations.orderSheetExit,
      ),
      curve: AppCurves.smoothOut,
    ),
    builder: (_) => sheet,
  );
}
