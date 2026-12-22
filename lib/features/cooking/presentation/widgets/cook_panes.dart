import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/screen_fold.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_header.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_photo.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_timer.dart';

/// How to make in two parts (`docs/DESIGN.md` §3b): the photo with the timer,
/// and the step with its buttons. They are side by side on a wide screen.
/// On a phone that stands half folded, the timer is on the upright half and
/// the step on the flat one.
class CookPanes extends StatelessWidget {
  const new({
    required this.session,
    required this.topBar,
    required this.steps,
    required this.onToggleTimer,
    super.key,
  });

  final CookingSession session;
  final Widget topBar;

  /// The step's text and the buttons.
  final Widget steps;
  final VoidCallback onToggleTimer;

  @override
  Widget build(BuildContext context) {
    final tabletop = ScreenFold.tabletop(context);
    final isAcross = tabletop != null;
    final width = MediaQuery.sizeOf(context).width;
    final crease = tabletop ?? ScreenFold.vertical(context);
    const all = CookLayout.photoFlex + CookLayout.stepFlex;

    return Flex(
      direction: isAcross ? .vertical : .horizontal,
      crossAxisAlignment: .stretch,
      children: [
        SizedBox(
          width: isAcross
              ? null
              : crease?.left ?? width * CookLayout.photoFlex / all,
          height: tabletop?.top,
          child: _TimerSide(
            session: session,
            topBar: topBar,
            onToggleTimer: onToggleTimer,
            isAcross: isAcross,
          ),
        ),
        SizedBox(
          width: isAcross ? null : crease?.width,
          height: tabletop?.height,
        ),
        Expanded(
          child: SafeArea(
            top: !isAcross,
            left: isAcross,
            bottom: false,
            child: Padding(
              padding: .only(top: isAcross ? 0 : AppSpacing.gap22),
              child: ContentWidth(child: steps),
            ),
          ),
        ),
      ],
    );
  }
}

/// The dimmed photo with the header and the timer on it.
class _TimerSide extends StatelessWidget {
  const new({
    required this.session,
    required this.topBar,
    required this.onToggleTimer,
    required this.isAcross,
  });

  final CookingSession session;
  final Widget topBar;
  final VoidCallback onToggleTimer;
  final bool isAcross;

  @override
  Widget build(BuildContext context) {
    final timer = session.timer;

    return Stack(
      fit: .expand,
      children: [
        CookPhoto(image: session.recipe.image),
        SafeArea(
          right: isAcross,
          bottom: false,
          child: Column(
            children: [
              CookHeader(session: session, topBar: topBar),
              Expanded(
                child: Padding(
                  padding: const .all(AppSpacing.gap12),
                  // Half a phone is lower than the timer.
                  child: FittedBox(
                    fit: .scaleDown,
                    child: timer == null
                        ? const SizedBox.square(dimension: CookLayout.timerSize)
                        : CookTimer(
                            timer: timer,
                            stepIndex: session.stepIndex,
                            onToggle: onToggleTimer,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
