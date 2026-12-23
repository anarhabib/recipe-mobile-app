import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/motion/release_curve.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Makes the Recipe detail sheet grow over the photo when it is swiped up,
/// and shrink back when it is swiped down (animation 38). It always settles
/// on one of those two sizes, and goes on at the speed of the finger.
///
/// Swiping the list resizes the sheet first and then scrolls the list. The
/// list must be `primary: true` to take part. The handle, the title row and
/// the bottom bar don't scroll, so this widget listens to swipes on them.
class RecipePullSheet extends StatefulWidget {
  const new({required this.frame, required this.child, super.key});

  final RecipeDetailFrame frame;
  final Widget child;

  @override
  State<RecipePullSheet> createState() => _RecipePullSheetState();
}

class _RecipePullSheetState extends State<RecipePullSheet> {
  final _sheet = DraggableScrollableController();

  /// Measures the finger, wherever on the sheet it is.
  var _finger = VelocityTracker.withKind(PointerDeviceKind.touch);

  @override
  void dispose() {
    _sheet.dispose();
    super.dispose();
  }

  void _drag(DragUpdateDetails details) {
    final share = _sheet.pixelsToSize(details.delta.dy);

    _sheet.jumpTo(
      (_sheet.size - share).clamp(
        widget.frame.sheetRest,
        widget.frame.sheetFull,
      ),
    );
  }

  void _letGo() {
    final speed = _finger.getVelocity().pixelsPerSecond.dy;

    // Flutter's own snap starts right after this event, always at one
    // constant speed. Ours takes its place.
    scheduleMicrotask(() {
      if (mounted) _settle(speed);
    });
  }

  void _settle(double speed) {
    if (!_sheet.isAttached) return;

    final (photoHeight: _, :sheetRest, :sheetFull) = widget.frame;
    final size = _sheet.size;
    if (size <= sheetRest || size >= sheetFull) return;

    final isFlick = speed.abs() > RecipeDetailLayout.sheetFlick;
    final goesUp = isFlick ? speed < 0 : size > (sheetRest + sheetFull) / 2;
    final target = goesUp ? sheetFull : sheetRest;
    if (ReducedMotion.isOn(context)) return _sheet.jumpTo(target);

    const duration = AppDurations.sheetSettle;
    final perAnimation =
        _sheet.pixelsToSize(-speed) *
        (duration.inMicroseconds / Duration.microsecondsPerSecond);

    _sheet.animateTo(
      target,
      duration: duration,
      curve: ReleaseCurve(speed: perAnimation / (target - size)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _sheet,
      initialChildSize: widget.frame.sheetRest,
      minChildSize: widget.frame.sheetRest,
      maxChildSize: widget.frame.sheetFull,
      snap: true,
      builder: (context, scroll) => PrimaryScrollController(
        controller: scroll,
        child: Listener(
          onPointerDown: (event) {
            _finger = VelocityTracker.withKind(event.kind)
              ..addPosition(event.timeStamp, event.position);
          },
          onPointerMove: (event) =>
              _finger.addPosition(event.timeStamp, event.position),
          onPointerUp: (_) => _letGo(),
          onPointerCancel: (_) => _letGo(),
          child: GestureDetector(
            // While the recipe loads there is no list yet, and the sheet
            // can't be moved without one.
            onVerticalDragUpdate: (details) {
              if (scroll.hasClients) _drag(details);
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
