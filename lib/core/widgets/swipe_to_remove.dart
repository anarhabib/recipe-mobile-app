import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/widgets/remove_knob.dart';
import 'package:nush/core/widgets/remove_learned.dart';
import 'package:nush/core/widgets/remove_motion.dart';

/// A row that is removed like on an iPhone (animations 50 and 51). A swipe
/// to the left shows a small red button, and a tap on it removes the row. A
/// long swipe removes it at once. Every row that can be removed uses this.
///
/// Give each row a key of its own: the next one must not take over its
/// state. Screen readers can't swipe, so they get [semanticLabel] as an
/// action of the row.
class SwipeToRemove extends ConsumerStatefulWidget {
  const new({
    required this.semanticLabel,
    required this.onRemove,
    required this.child,
    this.showsHint = false,
    this.isClipped = false,
    this.gapBelow = 0,
    super.key,
  });

  /// Says what is removed.
  final String semanticLabel;

  /// Called when the row has left.
  final VoidCallback onRemove;
  final Widget child;

  /// Whether this row shows how it works, until the user knows.
  final bool showsHint;

  /// Keeps the moving row inside its own space, for rows in a card.
  final bool isClipped;

  /// The space to the next row. It closes together with the row.
  final double gapBelow;

  @override
  ConsumerState<SwipeToRemove> createState() => _SwipeToRemoveState();
}

class _SwipeToRemoveState extends ConsumerState<SwipeToRemove>
    with TickerProviderStateMixin {
  late final _motion = RemoveMotion(vsync: this);
  var _isOpen = false;
  var _hasHinted = false;

  /// What is left to do while the row is leaving.
  VoidCallback? _pendingRemove;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasHinted || !widget.showsHint || ReducedMotion.isOn(context)) return;

    // A row built where nobody can see it, such as behind another page, waits.
    if (!TickerMode.valuesOf(context).enabled) return;

    _hasHinted = true;
    if (!ref.read(removeLearnedProvider)) _motion.hint();
  }

  @override
  void dispose() {
    _motion.dispose();
    // The list went away before the row had left, such as for another day.
    // Not now: widgets can't be told of a change while they are removed.
    if (_pendingRemove case final remove?) scheduleMicrotask(remove);
    super.dispose();
  }

  void _settle({required bool isOpen}) {
    setState(() => _isOpen = isOpen);
    _motion.settle(
      ReducedMotion.duration(context, AppDurations.removeSettle),
      isOpen: isOpen,
    );
  }

  void _close() {
    if (_isOpen && _pendingRemove == null) _settle(isOpen: false);
  }

  void _endDrag(DragEndDetails details) {
    final step = _motion.stepAfter(
      width: context.size?.width ?? 0,
      velocity: details.primaryVelocity ?? 0,
    );

    // One swipe counts once: not again while the row is already open.
    if (step != .close && !_isOpen) {
      ref.read(removeLearnedProvider.notifier).countSwipe();
    }

    switch (step) {
      case .remove:
        unawaited(_remove());
      case .open:
        _settle(isOpen: true);
      case .close:
        _settle(isOpen: false);
    }
  }

  Future<void> _remove() async {
    if (_pendingRemove != null) return;

    setState(() => _pendingRemove = widget.onRemove);
    await _motion.leave(
      width: context.size?.width ?? 0,
      slide: ReducedMotion.duration(context, AppDurations.removeSlide),
      collapse: ReducedMotion.duration(context, AppDurations.removeCollapse),
    );
    if (!mounted) return;

    final remove = _pendingRemove;
    setState(() {
      _pendingRemove = null;
      _isOpen = false;
    });
    _motion.reset();
    remove?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isLeaving = _pendingRemove != null;

    return TapRegion(
      onTapOutside: (_) => _close(),
      child: IgnorePointer(
        ignoring: isLeaving,
        child: GestureDetector(
          onTap: _isOpen ? _close : null,
          onHorizontalDragStart: (_) => _motion.grab(),
          onHorizontalDragUpdate: (details) =>
              _motion.dragBy(details.primaryDelta ?? 0),
          onHorizontalDragEnd: _endDrag,
          onHorizontalDragCancel: _close,
          child: AnimatedBuilder(
            animation: _motion.changes,
            builder: (context, row) => Align(
              alignment: .topCenter,
              heightFactor: _motion.height,
              child: Padding(
                padding: .only(bottom: widget.gapBelow),
                child: _layers(row),
              ),
            ),
            child: _row(),
          ),
        ),
      ),
    );
  }

  /// The red button, and the row that moves away from it.
  Widget _layers(Widget? row) {
    return Stack(
      clipBehavior: widget.isClipped ? .hardEdge : .none,
      children: [
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          child: RemoveKnob(
            // Shrinks with the row's space at the end.
            reveal: _motion.reveal * _motion.height,
            onTap: () => unawaited(_remove()),
          ),
        ),
        Transform.translate(offset: Offset(_motion.offset, 0), child: row),
      ],
    );
  }

  Widget _row() {
    return MergeSemantics(
      child: Semantics(
        customSemanticsActions: {
          CustomSemanticsAction(label: widget.semanticLabel): () =>
              unawaited(_remove()),
        },
        // An open row only closes at a tap.
        child: IgnorePointer(ignoring: _isOpen, child: widget.child),
      ),
    );
  }
}
