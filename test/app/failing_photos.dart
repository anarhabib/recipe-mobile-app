import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:nush/core/photos/photo_size.dart';

import 'fake_photo.dart';

/// Photos of which the [missing] files fail until they are removed from it.
class FailingPhotos {
  new(this.missing);

  final Set<String> missing;
  int failures = 0;

  ImageProvider photo(String file, PhotoSize size) => _Photo(this, file, size);
}

class _Photo extends FakePhoto {
  const new(this.photos, super.file, super.size);

  final FailingPhotos photos;

  @override
  ImageStreamCompleter loadImage(FakePhoto key, ImageDecoderCallback decode) {
    if (!photos.missing.contains(file)) return super.loadImage(key, decode);

    photos.failures++;
    // As the real photos do: a failed one isn't remembered.
    scheduleMicrotask(() => PaintingBinding.instance.imageCache.evict(key));

    return OneFrameImageStreamCompleter(
      Future.error(Exception('No photo $file')),
    );
  }
}
