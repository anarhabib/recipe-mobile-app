import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/utils/hex_color.dart';

void main() {
  test('parseHexColor turns #RRGGBB into an opaque ARGB number', () {
    expect(parseHexColor('#F4EBD3'), 0xFFF4EBD3);
    expect(parseHexColor('#d9481c'), 0xFFD9481C);
  });

  test('parseHexColor rejects anything else', () {
    for (final bad in ['F4EBD3', '#FFF', '#F4EBD3FF', '#GGGGGG', '']) {
      expect(() => parseHexColor(bad), throwsFormatException, reason: bad);
    }
  });
}
