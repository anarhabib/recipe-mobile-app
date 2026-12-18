import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Makes the Recipe detail sheet grow over the photo when it is swiped up,
/// and shrink back when it is swiped down (animation 38). It always settles
/// on one of those two sizes.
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

  void _settle(DragEndDetails details) {
    final (photoHeight: _, :sheetRest, :sheetFull) = widget.frame;
    final speed = details.velocity.pixelsPerSecond.dy;
    final isFlick = speed.abs() > RecipeDetailLayout.sheetFlick;
    final goesUp = isFlick
        ? speed < 0
        : _sheet.size > (sheetRest + sheetFull) / 2;
    final target = goesUp ? sheetFull : sheetRest;

    if (ReducedMotion.isOn(context)) {
      _sheet.jumpTo(target);

      return;
    }

    _sheet.animateTo(
      target,
      duration: AppDurations.sheetSettle,
      curve: AppCurves.smoothOut,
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
      snapAnimationDuration: AppDurations.sheetSettle,
      builder: (context, scroll) => PrimaryScrollController(
        controller: scroll,
        child: GestureDetector(
          // While the recipe loads there is no list yet, and the sheet
          // can't be moved without one.
          onVerticalDragUpdate: (details) {
            if (scroll.hasClients) _drag(details);
          },
          onVerticalDragEnd: (details) {
            if (scroll.hasClients) _settle(details);
          },
          child: widget.child,
        ),
      ),
    );
  }
}
