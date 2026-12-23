import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:mise/features/profile/data/avatar_maker.dart';

void main() {
  test('a wide photo becomes a small square', () {
    final wide = images.encodeJpg(images.Image(width: 900, height: 500));

    final avatar = images.decodeJpg(cropAvatar(wide));

    expect(avatar?.width, avatarPixels);
    expect(avatar?.height, avatarPixels);
  });

  test('bytes that are no photo are refused', () {
    expect(() => cropAvatar(Uint8List(8)), throwsException);
  });
}
