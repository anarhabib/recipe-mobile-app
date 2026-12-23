import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/features/cooking/domain/cooking_session.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';

/// One thin segment per step, like the bar over a story. Finished steps are
/// full, and the current one fills with its timer (animation 25).
class CookProgressBar extends StatelessWidget {
  const new({required this.session, super.key});

  final CookingSession session;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context)
          .cookStepOf(session.stepIndex + 1, session.stepCount),
      child: Row(
        spacing: CookLayout.segmentGap,
        children: [
          for (var index = 0; index < session.stepCount; index++)
            Expanded(child: _Segment(fill: _fillOf(index))),
        ],
      ),
    );
  }

  double _fillOf(int index) {
    final progress = session.progressOf(index);
    if (index != session.stepIndex) return progress;

    return math.max(CookLayout.segmentMinFill, progress);
  }
}

class _Segment extends StatelessWidget {
  const new({required this.fill});

  final double fill;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return ClipRRect(
      borderRadius: AppRadii.pill,
      child: Container(
        height: CookLayout.segmentHeight,
        color: palette.darkTrack,
        child: AnimatedFractionallySizedBox(
          widthFactor: fill,
          alignment: .centerLeft,
          duration: ReducedMotion.duration(context, AppDurations.storyProgress),
          curve: AppCurves.smoothOut,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: palette.oliveLight,
              borderRadius: AppRadii.pill,
            ),
          ),
        ),
      ),
    );
  }
}
