import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/opening/opening_cover.dart';
import 'package:mise/app/opening/opening_motion.dart';
import 'package:mise/core/motion/entrance_gate.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/nush_badge.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';

/// The first frames of the app are slow to draw (measured: up to 100 ms),
/// so the opening holds still until they are over. The phone's own start
/// screen already shows the same logo, so nothing seems to wait.
const _slowFrames = 4;

/// The opening (animation 1), at every start of the app: an olive screen
/// with the logo shrinks, rises and sits down on the small
/// [NushBadge] of the screen below it.
///
/// [child] is built and loads below the olive, but its entrances wait until
/// the olive has mostly left. With animations off, [child] is there at once.
class OpeningSplash extends ConsumerStatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<OpeningSplash> createState() => _OpeningSplashState();
}

class _OpeningSplashState extends ConsumerState<OpeningSplash>
    with SingleTickerProviderStateMixin {
  late final OpeningMotion _motion;

  /// Where the badge is. Null until the olive starts to shrink.
  Rect? _badge;
  var _hasStarted = false;
  var _isRevealed = false;
  var _isDone = false;

  @override
  void initState() {
    super.initState();
    // Someone who opens the app every day shouldn't wait as long.
    _motion = OpeningMotion(
      vsync: this,
      isFirstStart: !ref.read(welcomeSeenProvider),
    );
    _motion.controller.addListener(_follow);
  }

  // Not initState: reading the animation setting needs the context.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) return;

    _hasStarted = true;
    if (ReducedMotion.isOn(context)) {
      _isRevealed = true;
      _isDone = true;

      return;
    }
    _startAfterFrames(_slowFrames);
  }

  /// Starts the animation once [count] frames have been drawn.
  void _startAfterFrames(int count) {
    if (count == 0) {
      _motion.controller.forward();

      return;
    }
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        if (mounted) _startAfterFrames(count - 1);
      })
      ..scheduleFrame();
  }

  /// Finds the badge, starts the screen below and removes the olive, each
  /// at its moment.
  void _follow() {
    if (_badge == null && _motion.isShrinking) {
      setState(() => _badge = _findBadge(context));
    }
    if (!_isRevealed && _motion.isRevealing) {
      setState(() => _isRevealed = true);
    }
    if (!_isDone && _motion.controller.isCompleted) {
      setState(() => _isDone = true);
    }
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: EntranceGate(
            isOpen: _isRevealed,
            isLogoLanded: _isDone,
            child: widget.child,
          ),
        ),
        if (!_isDone)
          Positioned.fill(
            // Touches reach the screen as soon as it can be seen.
            child: IgnorePointer(
              ignoring: _isRevealed,
              child: OpeningCover(motion: _motion, badge: _badge),
            ),
          ),
      ],
    );
  }
}

/// The place of the first [NushBadge] below [context] on the screen, or
/// null when the screen has none.
Rect? _findBadge(BuildContext context) {
  Rect? found;

  void visit(Element element) {
    if (found != null) return;
    if (element.widget is! NushBadge) return element.visitChildren(visit);

    final box = element.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      found = box.localToGlobal(Offset.zero) & box.size;
    }
  }

  context.visitChildElements(visit);

  return found;
}
