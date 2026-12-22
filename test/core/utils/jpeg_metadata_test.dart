import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/utils/jpeg_metadata.dart';

void main() {
  const start = [0xFF, 0xD8];
  // Every part: its code, its length with these two bytes, its content.
  const jfif = [0xFF, 0xE0, 0x00, 0x03, 1];
  const exifWithPlace = [0xFF, 0xE1, 0x00, 0x06, 40, 49, 0, 0];
  const comment = [0xFF, 0xFE, 0x00, 0x04, 9, 9];
  const table = [0xFF, 0xDB, 0x00, 0x04, 7, 7];
  // The picture may hold bytes that look like a part's start.
  const picture = [0xFF, 0xDA, 0x00, 0x02, 5, 0xFF, 0xE1, 5, 0xFF, 0xD9];

  Uint8List jpeg(List<List<int>> parts) {
    return Uint8List.fromList([for (final part in parts) ...part]);
  }

  test('the place and comments go, the picture stays', () {
    final photo = jpeg([start, jfif, exifWithPlace, table, comment, picture]);

    expect(JpegMetadata.strip(photo), jpeg([start, jfif, table, picture]));
  });

  test('what is not a whole JPEG gives nothing to send', () {
    expect(JpegMetadata.strip(Uint8List(0)), isNull);
    expect(JpegMetadata.strip(Uint8List.fromList([1, 2, 3, 4, 5])), isNull);
    expect(JpegMetadata.strip(jpeg([start, exifWithPlace])), isNull);
    expect(
      JpegMetadata.strip(
        jpeg([
          start,
          [0xFF, 0xE1, 0xFF, 0xFF, 1],
        ]),
      ),
      isNull,
    );
  });
}
