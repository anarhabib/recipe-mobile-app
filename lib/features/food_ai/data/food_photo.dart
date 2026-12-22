import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_photo.g.dart';

/// Opens the camera and gives a small JPEG for the AI, or null when the user
/// closes the camera.
typedef FoodPhotoTaker = Future<Result<Uint8List?>> Function();

/// How the app takes a photo for the AI. A provider, so tests need no camera.
@riverpod
FoodPhotoTaker foodPhotoTaker(Ref ref) => _takePhoto;

// Enough to tell foods apart, and only about 0.3 MB to send.
const double _maxSide = 1280;
const _quality = 80;

Future<Result<Uint8List?>> _takePhoto() async {
  try {
    final photo = await ImagePicker().pickImage(
      source: .camera,
      maxWidth: _maxSide,
      maxHeight: _maxSide,
      imageQuality: _quality,
      requestFullMetadata: false,
    );

    return Ok(await photo?.readAsBytes());
  } on PlatformException catch (error) {
    // No camera, or the user didn't allow it.
    return Err(DataFailure(error));
  }
}
