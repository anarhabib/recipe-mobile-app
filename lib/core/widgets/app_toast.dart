import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/layout/app_layout.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/toast_island.dart';

/// A short message that drops in from the top, stays about 3 seconds and
/// leaves by itself (animation 24 in `docs/DESIGN.md`).
///
/// Call [AppToast.show]. It lies above everything, also the tab bar, and
/// doesn't block taps.
class AppToast extends StatefulWidget {
  const new _({
    required this.title,
    required this.message,
    required this.onHidden,
  });

  /// The bold first sentence.
  final String title;
  final String message;
  final VoidCallback onHidden;

  static OverlayEntry? _shown;

  /// Shows a toast. One that is still there makes place for it.
  static void show(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    _remove(_shown);

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => AppToast._(
        title: title,
        message: message,
        onHidden: () => _remove(entry),
      ),
    );
    _shown = entry;
    Overlay.of(context, rootOverlay: true).insert(entry);
  }

  static void _remove(OverlayEntry? entry) {
    if (entry == null) return;

    if (identical(_shown, entry)) _shown = null;
    if (!entry.mounted) return;

    entry
      ..remove()
      ..dispose();
  }

  @override
  State<AppToast> createState() => _AppToastState();
}

class _AppToastState extends State<AppToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.toastEnter,
      reverseDuration: AppDurations.toastExit,
    );
    _hideTimer = Timer(AppDurations.toastVisible, _hide);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.value > 0 || _controller.isAnimating) return;

    if (ReducedMotion.isOn(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  Future<void> _hide() async {
    if (!ReducedMotion.isOn(context)) {
      await _controller.reverse().orCancel.onError<TickerCanceled>((_, _) {});
    }
    if (mounted) widget.onHidden();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: AppSpacing.gap16,
      right: AppSpacing.gap16,
      top: MediaQuery.paddingOf(context).top + AppSpacing.gap14,
      child: IgnorePointer(
        child: Semantics(
          liveRegion: true,
          container: true,
          // Above the screens there is no Material to set a text style.
          child: Material(
            type: .transparency,
            child: ContentWidth(
              maxWidth: AppLayout.toastMax,
              child: ToastIsland(
                animation: _controller,
                title: widget.title,
                message: widget.message,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
