import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as images;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'avatar_maker.g.dart';

/// Makes a small square JPEG out of a picked photo.
typedef AvatarMaker = Future<Uint8List> Function(Uint8List photo);

/// A provider, because tests have no second thread to do it on.
@riverpod
AvatarMaker avatarMaker(Ref ref) {
  return (photo) => compute(cropAvatar, photo);
}

/// Sharp on every phone: the biggest avatar is 88 points wide.
const avatarPixels = 320;
const _quality = 82;

/// The middle of [photo] as a square. Throws an [Exception] for bytes
/// that aren't a photo.
Uint8List cropAvatar(Uint8List photo) {
  final image = images.decodeJpg(photo);
  if (image == null) throw const FormatException('Not a JPEG');

  final square = images.copyResizeCropSquare(
    image,
    size: avatarPixels,
    interpolation: images.Interpolation.average,
  );

  return images.encodeJpg(square, quality: _quality);
}
