import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_photo.g.dart';

/// Opens the camera and gives the user's photo of the dish, or null when
/// they close the camera. The photo stays on the phone.
typedef OwnPhotoTaker = Future<Result<Uint8List?>> Function();

/// How the app takes a photo. A provider, so tests need no camera.
@riverpod
OwnPhotoTaker ownPhotoTaker(Ref ref) => _takePhoto;

// A little larger than the 1080 × 1920 story, so cropping stays sharp.
const double _maxWidth = 1440;
const double _maxHeight = 2560;

Future<Result<Uint8List?>> _takePhoto() async {
  try {
    final photo = await ImagePicker().pickImage(
      source: .camera,
      maxWidth: _maxWidth,
      maxHeight: _maxHeight,
    );

    return Ok(await photo?.readAsBytes());
  } on PlatformException catch (error) {
    // No camera, or the user didn't allow it.
    return Err(DataFailure(error));
  }
}
