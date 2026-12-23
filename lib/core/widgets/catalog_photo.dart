import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/photos/photo_attempt.dart';
import 'package:nush/core/photos/photo_size.dart';
import 'package:nush/core/photos/photo_source.dart';

/// Builds what is in a photo's place. `isMissing` is false while the photo
/// loads, and true once it couldn't be loaded.
typedef PhotoStandIn = Widget Function({required bool isMissing});

/// A dish photo from our server, filling its whole box.
///
/// [standIn] is there while the photo loads and stays when it can't be
/// loaded. [PhotoAttempt] then tries again every now and then, and the photo
/// fades in over it (animation 47) when it comes. A full-size photo shows
/// the small one of the card first, which is usually on the phone already.
class CatalogPhoto extends ConsumerStatefulWidget {
  const new({
    required this.file,
    required this.standIn,
    this.size = .card,
    this.decodeWidth,
    super.key,
  });

  /// The file name, such as `shah-plov.jpg`. Null shows only [standIn].
  final String? file;
  final PhotoStandIn standIn;
  final PhotoSize size;

  /// Decodes small photos at fewer pixels, to save memory. Null decodes the
  /// whole photo.
  final int? decodeWidth;

  /// Nothing in the photo's place, for a screen that looks right without it.
  static Widget nothing({required bool isMissing}) => const SizedBox.shrink();

  @override
  ConsumerState<CatalogPhoto> createState() => _CatalogPhotoState();
}

class _CatalogPhotoState extends ConsumerState<CatalogPhoto> {
  /// Keeps the stand-in's animation while the photo is tried again.
  final GlobalKey _standInKey = GlobalKey();

  /// Stays true during the next tries, so the stand-in doesn't flicker.
  bool _hasFailed = false;

  @override
  void didUpdateWidget(CatalogPhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.file != widget.file) _hasFailed = false;
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.file;
    if (name == null) return widget.standIn(isMissing: true);

    final photo = ref.watch(photoSourceProvider)(name, widget.size);

    return Image(
      // A new key loads a photo that failed again. A loaded one is still in
      // memory, so it stays on the screen.
      key: ValueKey(ref.watch(photoAttemptProvider)),
      image: ResizeImage.resizeIfNeeded(widget.decodeWidth, null, photo),
      fit: .cover,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, isReady) =>
          isReady ? child : _fadeIn(name, child, isLoaded: frame != null),
      errorBuilder: (context, error, stackTrace) {
        _reportFailure();

        return _below(name);
      },
    );
  }

  Widget _below(String name) {
    return KeyedSubtree(
      key: _standInKey,
      child: widget.size == .full
          ? CatalogPhoto(file: name, standIn: widget.standIn)
          : widget.standIn(isMissing: _hasFailed),
    );
  }

  Widget _fadeIn(String name, Widget photo, {required bool isLoaded}) {
    return Stack(
      fit: .expand,
      children: [
        _below(name),
        AnimatedOpacity(
          opacity: isLoaded ? 1 : 0,
          duration: ReducedMotion.duration(context, AppDurations.photoFade),
          curve: AppCurves.smoothOut,
          child: photo,
        ),
      ],
    );
  }

  void _reportFailure() {
    _hasFailed = true;
    // A provider can't be changed while the widgets are being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(photoAttemptProvider.notifier).photoFailed();
    });
  }
}
