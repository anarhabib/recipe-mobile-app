import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/features/cooking/domain/cooking_session.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_step_text.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_timer.dart';

/// The timer and the step's text, between the top bar and the buttons. It
/// scrolls when a long step doesn't fit a short phone.
class CookBody extends StatefulWidget {
  const new({
    required this.session,
    required this.languageCode,
    required this.onToggleTimer,
    this.end,
    super.key,
  });

  final CookingSession session;
  final String languageCode;

  /// Null leaves the timer out: a wide screen has it next to the text.
  final VoidCallback? onToggleTimer;

  /// Under the step's text, such as the list of all steps.
  final Widget? end;

  @override
  State<CookBody> createState() => _CookBodyState();
}

class _CookBodyState extends State<CookBody> {
  final _scroll = ScrollController();

  @override
  void didUpdateWidget(CookBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    final isSameStep = oldWidget.session.stepIndex == widget.session.stepIndex;
    if (isSameStep || !_scroll.hasClients) return;

    // A new step starts at its top.
    _scroll.jumpTo(0);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    final onToggleTimer = widget.onToggleTimer;
    final timer = session.timer;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        controller: _scroll,
        padding: const .fromLTRB(
          AppSpacing.screenSideWide,
          AppSpacing.gap12,
          AppSpacing.screenSideWide,
          AppSpacing.gap18,
        ),
        child: Column(
          spacing: AppSpacing.gap22,
          children: [
            if (onToggleTimer != null)
              if (timer == null)
                SizedBox(height: _photoGap(constraints.maxHeight))
              else
                CookTimer(
                  timer: timer,
                  stepIndex: session.stepIndex,
                  onToggle: onToggleTimer,
                ),
            _StepSwap(session: session, languageCode: widget.languageCode),
            ?widget.end,
          ],
        ),
      ),
    );
  }

  /// The free space over the photo on a step without a timer. On tall
  /// phones the text stays at the same height as on the other steps.
  static double _photoGap(double height) {
    return math.min(CookLayout.timerSize, height * CookLayout.photoGapShare);
  }
}

/// Swaps the step's text. The new one slides in out of a blur from the side
/// the cook moves toward (animation 27).
class _StepSwap extends StatelessWidget {
  const new({required this.session, required this.languageCode});

  final CookingSession session;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final shift = session.movedForward
        ? CookLayout.stepShift
        : -CookLayout.stepShift;

    return BlurSwap(
      slideFrom: Offset(shift, 0),
      duration: AppDurations.stepSwap,
      alignment: .topLeft,
      // As wide as the screen, so short and long steps share an edge.
      child: SizedBox(
        key: ValueKey(session.stepIndex),
        width: double.infinity,
        child: CookStepText(session: session, languageCode: languageCode),
      ),
    );
  }
}
