import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/opening/after_frames.dart';
import 'package:nush/app/opening/badge_place.dart';
import 'package:nush/app/opening/opening_cover.dart';
import 'package:nush/app/opening/opening_load.dart';
import 'package:nush/app/opening/opening_motion.dart';
import 'package:nush/app/opening/opening_offline.dart';
import 'package:nush/app/opening/opening_photos.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/entrance_gate.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/photos/photo_attempt.dart';
import 'package:nush/core/photos/photo_source.dart';
import 'package:nush/core/widgets/nush_badge.dart';
import 'package:nush/features/onboarding/data/welcome_seen.dart';
import 'package:nush/features/onboarding/presentation/providers/welcome_recipes.dart';
import 'package:nush/features/recipes/data/has_saved_recipes.dart';
import 'package:nush/features/recipes/presentation/providers/discover_controller.dart';

/// The app's first frames are slow to draw, so the opening waits for them.
const _slowFrames = 4;

/// The opening (animation 1), at every start of the app: an olive screen
/// with the logo shrinks, rises and sits down on the small
/// [NushBadge] of the screen below it.
///
/// [child] is built and loads below the olive, but its entrances wait until
/// the olive has mostly left. The olive stays until enough photos of the
/// first screen are loaded ([OpeningLoad]), so nobody sees a screen without
/// photos. With animations off, it just goes away then.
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
  var _isOffline = false;

  /// The newest try. Null once the app opens.
  OpeningLoad? _load;
  Timer? _patience;
  late final ProviderSubscription<int> _attempts;
  late final bool _hasSavedRecipes;
  var _isRevealed = false;
  var _isDone = false;

  @override
  void initState() {
    super.initState();
    // Read before anything is downloaded.
    _hasSavedRecipes = ref.read(hasSavedRecipesProvider);
    // Someone who opens the app every day shouldn't wait as long.
    _motion = OpeningMotion(
      vsync: this,
      isFirstStart: !ref.read(welcomeSeenProvider),
    );
    _motion.controller.addListener(_follow);
    _attempts = ref.listenManual(photoAttemptProvider, (_, _) => _loadAgain());
  }

  // Not initState: reading the animation setting needs the context.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) return;

    _hasStarted = true;
    unawaited(_openWhenLoaded());
  }

  /// Keeps the olive until the first screen's photos are there.
  Future<void> _openWhenLoaded() async {
    final load = _load = OpeningLoad();
    _patience?.cancel();
    _patience = Timer(AppDurations.openingPatience, () => _openIfEnough(load));

    await _loadPhotos(load);
    if (mounted) _openIfEnough(load);
  }

  Future<void> _loadPhotos(OpeningLoad load) async {
    // Listening keeps the provider alive while it loads.
    final listening = ref.listenManual(openingPhotosProvider, (_, _) {});

    try {
      final photos = await ref.read(openingPhotosProvider.future);
      if (!mounted) return;

      final source = ref.read(photoSourceProvider);
      await load.run(context, photos, source);
    } on Exception {
      // Without recipes the load never becomes enough.
    } finally {
      listening.close();
    }
  }

  /// Opens the app, or says why it waits. [PhotoAttempt] then tries again
  /// by itself, and so can the user.
  void _openIfEnough(OpeningLoad load) {
    if (load != _load) return;
    if (!load.canOpen(hasSavedRecipes: _hasSavedRecipes)) {
      setState(() => _isOffline = true);

      return ref.read(photoAttemptProvider.notifier).photoFailed();
    }

    _load = null;
    _patience?.cancel();
    _attempts.close();
    setState(() => _isOffline = false);
    if (!ReducedMotion.isOn(context)) {
      return afterFrames(_slowFrames, () {
        if (mounted) _motion.controller.forward();
      });
    }

    setState(() => _isRevealed = _isDone = true);
  }

  /// Loads again what is missing: the recipes, or only photos.
  void _loadAgain() {
    if (!(_load?.hasRecipes ?? false)) {
      ref
        ..invalidate(welcomeRecipesProvider)
        ..invalidate(discoverControllerProvider)
        ..invalidate(openingPhotosProvider);
    }
    unawaited(_openWhenLoaded());
  }

  void _tryAgain() {
    setState(() => _isOffline = false);
    ref.read(photoAttemptProvider.notifier).tryAgain();
  }

  /// Finds the badge, starts the screen below and removes the olive, each
  /// at its moment.
  void _follow() {
    if (_badge == null && _motion.isShrinking) {
      setState(() => _badge = findBadgePlace(context));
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
    _patience?.cancel();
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
              child: OpeningCover(
                motion: _motion,
                badge: _badge,
                isLoading: _load != null && !_isOffline,
              ),
            ),
          ),
        if (_isOffline)
          Positioned.fill(child: OpeningOffline(onRetry: _tryAgain)),
      ],
    );
  }
}
