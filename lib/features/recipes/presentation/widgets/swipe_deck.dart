import 'dart:async';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/swipe_choice.dart';
import 'package:nush/features/recipes/domain/services/swipe_judge.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_buttons.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layer.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_motion.dart';

/// One recipe at a time, on a stack of cards. A swipe to the right saves the
/// recipe, one to the left skips it, and the two buttons do the same. After
/// the last recipe the first one comes again.
class SwipeDeck extends StatefulWidget {
  const new({
    required this.recipes,
    required this.cardBuilder,
    required this.isFavorite,
    required this.showNudge,
    required this.onSwiped,
    required this.onDragged,
    required this.onUnfavorite,
    required this.middle,
    super.key,
  });

  /// At least one.
  final List<Recipe> recipes;

  /// Draws a recipe's card. `depth` is 0 for the top card.
  final Widget Function(Recipe recipe, int depth) cardBuilder;
  final bool Function(Recipe recipe) isFavorite;

  /// Whether the first card moves by itself to show that it can be swiped.
  final bool showNudge;
  final void Function(Recipe recipe, SwipeChoice choice) onSwiped;
  final ValueChanged<Recipe> onUnfavorite;

  /// What stands between the skip and favorite buttons.
  final Widget middle;

  /// A card was swiped away with the finger, not with a button.
  final VoidCallback onDragged;

  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck> with TickerProviderStateMixin {
  late final SwipeMotion _motion = SwipeMotion(vsync: this);

  /// How many cards were swiped, also when the deck started again.
  var _turn = 0;
  var _likes = 0;
  var _isLeaving = false;
  var _hasStarted = false;

  Recipe get _top => _recipeAt(0);

  Recipe _recipeAt(int depth) {
    return widget.recipes[(_turn + depth) % widget.recipes.length];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A deck built where nobody can see it waits.
    if (_hasStarted || !TickerMode.valuesOf(context).enabled) return;

    _hasStarted = true;
    if (widget.showNudge && !ReducedMotion.isOn(context)) _motion.nudge();
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  void _letGo(double speed, double width) {
    if (_isLeaving) return;

    final choice = SwipeJudge.judge(
      distance: _motion.offset,
      speed: speed,
      width: width,
    );
    if (choice == null) {
      return _motion.glideBack(
        ReducedMotion.duration(context, AppDurations.swipeBack),
      );
    }

    widget.onDragged();
    unawaited(_swipe(choice, width));
  }

  Future<void> _swipe(SwipeChoice choice, double width) async {
    if (_isLeaving) return;

    setState(() {
      _isLeaving = true;
      if (choice == .favorite) _likes++;
    });
    // Saved at once, so leaving the screen mid-flight loses nothing.
    widget.onSwiped(_top, choice);
    await _motion.flyAway(
      choice,
      width: width,
      duration: ReducedMotion.duration(context, AppDurations.swipeAway),
    );
    if (!mounted) return;

    _motion.reset();
    setState(() {
      _turn++;
      _isLeaving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = widget.isFavorite(_top);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        return Column(
          spacing: AppSpacing.gap16,
          children: [
            GestureDetector(
              onHorizontalDragStart: (_) {
                if (!_isLeaving) _motion.grab();
              },
              onHorizontalDragUpdate: (details) {
                if (!_isLeaving) _motion.dragBy(details.delta.dx);
              },
              onHorizontalDragEnd: (details) =>
                  _letGo(details.velocity.pixelsPerSecond.dx, width),
              onHorizontalDragCancel: () => _letGo(0, width),
              child: _cards(width),
            ),
            RiseIn(
              order: 2,
              child: SwipeButtons(
                isFavorite: isFavorite,
                likes: _likes,
                middle: widget.middle,
                onSkip: () => unawaited(_swipe(.skip, width)),
                onFavorite: () => isFavorite && !_isLeaving
                    ? widget.onUnfavorite(_top)
                    : unawaited(_swipe(.favorite, width)),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _cards(double width) {
    // Never the same recipe twice: two photos with one Hero tag would break
    // the flight to Recipe detail.
    final count = min(SwipeLayout.shownCards, widget.recipes.length);

    return Padding(
      // Room for the cards that peek out.
      padding: .only(bottom: SwipeLayout.depthDrop * (count - 1)),
      child: Stack(
        clipBehavior: .none,
        children: [
          for (var depth = count - 1; depth >= 0; depth--)
            SwipeLayer(
              // The same key on its way to the top, so the card keeps its
              // photo and doesn't play its entrance again.
              key: ValueKey(_turn + depth),
              motion: _motion,
              depth: depth,
              width: width,
              child: widget.cardBuilder(_recipeAt(depth), depth),
            ),
        ],
      ),
    );
  }
}
