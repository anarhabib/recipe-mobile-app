import 'dart:typed_data';

/// Takes what a camera writes next to the picture out of a JPEG: the place,
/// the time and the phone's name. For photos that leave the phone.
///
/// The picture itself stays as it is. Its "turned by 90°" note goes too, so
/// use the original to show it.
abstract final class JpegMetadata {
  static const _marker = 0xFF;
  static const _startOfImage = 0xD8;
  static const _startOfScan = 0xDA;

  // APP1 to APP15 hold Exif, XMP and maker notes. APP0 is the format's own.
  static const _firstApp = 0xE1;
  static const _lastApp = 0xEF;
  static const _comment = 0xFE;

  /// Every part starts with FF, its code and two bytes of length.
  static const _headLength = 4;

  /// Null when [bytes] are not a JPEG that can be read, so nothing is sent
  /// by mistake with the place still in it.
  static Uint8List? strip(Uint8List bytes) {
    if (bytes.length < _headLength) return null;
    if (bytes[0] != _marker || bytes[1] != _startOfImage) return null;

    final kept = BytesBuilder()..add(Uint8List.sublistView(bytes, 0, 2));
    var at = 2;

    while (at + _headLength <= bytes.length && bytes[at] == _marker) {
      final code = bytes[at + 1];
      // The picture's own data begins, and nothing comes after it.
      if (code == _startOfScan) {
        kept.add(Uint8List.sublistView(bytes, at));

        return kept.takeBytes();
      }

      final end = at + 2 + (bytes[at + 2] << 8 | bytes[at + 3]);
      if (end > bytes.length) return null;
      if (!_isMetadata(code)) kept.add(Uint8List.sublistView(bytes, at, end));
      at = end;
    }

    return null;
  }

  static bool _isMetadata(int code) {
    return code == _comment || (code >= _firstApp && code <= _lastApp);
  }
}
