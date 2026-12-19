import 'package:flutter/widgets.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/cook_mode_controller.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_actions.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_body.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// The loaded recipe: the current step with the buttons under it. Swiping
/// left or right also changes the step.
class CookSteps extends StatelessWidget {
  const new({
    required this.session,
    required this.languageCode,
    required this.controller,
    required this.onToggleTimer,
    required this.onDone,
    super.key,
  });

  final CookingSession session;
  final String languageCode;
  final CookModeController controller;
  final VoidCallback onToggleTimer;
  final VoidCallback onDone;

  void _onSwipe(DragEndDetails details) {
    final speed = details.primaryVelocity ?? 0;
    if (speed <= -CookLayout.swipeSpeed) controller.nextStep();
    if (speed >= CookLayout.swipeSpeed) controller.previousStep();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            behavior: .opaque,
            // The buttons do the same for screen readers.
            excludeFromSemantics: true,
            onHorizontalDragEnd: _onSwipe,
            child: CookBody(
              session: session,
              languageCode: languageCode,
              onToggleTimer: onToggleTimer,
            ),
          ),
        ),
        CookActions(
          isFirst: session.isFirst,
          isLast: session.isLast,
          onPrevious: controller.previousStep,
          onNext: controller.nextStep,
          onDone: onDone,
        ),
      ],
    );
  }
}
