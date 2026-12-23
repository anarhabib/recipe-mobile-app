import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as images;
import 'package:image_picker/image_picker.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_photo_maker.g.dart';

/// Where the user's photo comes from.
enum OwnPhotoOrigin { camera, gallery }

/// Gives the user's photo of their dish as a small JPEG, or null when they
/// close the camera or the gallery.
typedef OwnPhotoPicker = Future<Result<Uint8List?>> Function(
  OwnPhotoOrigin origin,
);

/// How the app gets a photo. A provider, so tests need no camera.
@riverpod
OwnPhotoPicker ownPhotoPicker(Ref ref) => _pick;

/// Makes a photo small enough to share. Throws an [Exception] for bytes
/// that aren't a photo.
typedef OwnPhotoShrinker = Future<Uint8List> Function(Uint8List original);

/// A provider, because tests have no second thread to do it on.
@riverpod
OwnPhotoShrinker ownPhotoShrinker(Ref ref) => makeOwnPhoto;

/// The longest side in pixels (docs/ARCHITECTURE.md §13, Photos).
const _longestSide = 1080;
const _quality = 80;

Future<Result<Uint8List?>> _pick(OwnPhotoOrigin origin) async {
  try {
    final photo = await ImagePicker().pickImage(
      source: switch (origin) {
        .camera => .camera,
        .gallery => .gallery,
      },
      requestFullMetadata: false,
    );
    if (photo == null) return const Ok(null);

    return Ok(await makeOwnPhoto(await photo.readAsBytes()));
  } on Exception catch (error) {
    // No camera, not allowed, or not a photo the phone can read.
    return Err(DataFailure(error));
  }
}

/// [original] made smaller and written again as a JPEG. It is turned the
/// right way up, and the place and time the camera wrote into it are gone.
Future<Uint8List> makeOwnPhoto(Uint8List original) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(original);
  final codec = await ui.instantiateImageCodecWithSize(
    buffer,
    getTargetSize: _smaller,
  );
  final photo = (await codec.getNextFrame()).image;
  codec.dispose();

  final (:width, :height) = (width: photo.width, height: photo.height);
  final pixels = await photo.toByteData();
  photo.dispose();
  if (pixels == null) throw const FormatException('The photo has no pixels');

  // Apart from the screen's work, so nothing stands still meanwhile.
  return await compute(_encode, (pixels: pixels, width: width, height: height));
}

ui.TargetImageSize _smaller(int width, int height) {
  final longest = width > height ? width : height;
  if (longest <= _longestSide) {
    return ui.TargetImageSize(width: width, height: height);
  }

  return ui.TargetImageSize(
    width: (width * _longestSide / longest).round(),
    height: (height * _longestSide / longest).round(),
  );
}

Uint8List _encode(({ByteData pixels, int width, int height}) photo) {
  final image = images.Image.fromBytes(
    width: photo.width,
    height: photo.height,
    bytes: photo.pixels.buffer,
    numChannels: 4,
  );

  return images.encodeJpg(image, quality: _quality);
}
