import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/photos/photo_size.dart';

/// A dish photo without internet: one gray pixel, there from the first frame.
/// Tests can look at which [file] and [size] a widget asked for.
@immutable
class FakePhoto extends ImageProvider<FakePhoto> {
  const new(this.file, this.size);

  final String file;
  final PhotoSize size;

  @override
  Future<FakePhoto> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture(this);
  }

  @override
  ImageStreamCompleter loadImage(FakePhoto key, ImageDecoderCallback decode) {
    return OneFrameImageStreamCompleter(
      SynchronousFuture(ImageInfo(image: _pixel())),
    );
  }

  static ui.Image _pixel() {
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawColor(const Color(0xFF808080), .src);

    return recorder.endRecording().toImageSync(1, 1);
  }

  @override
  bool operator ==(Object other) {
    return other is FakePhoto && other.file == file && other.size == size;
  }

  @override
  int get hashCode => Object.hash(file, size);
}
