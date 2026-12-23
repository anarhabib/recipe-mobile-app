import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/layout/window_size.dart';

void main() {
  group('WindowSize.forSize', () {
    test('a phone is compact, also on its side', () {
      expect(WindowSize.forSize(const Size(390, 844)), WindowSize.compact);
      expect(WindowSize.forSize(const Size(844, 390)), WindowSize.compact);
    });

    test('an open foldable and an upright tablet are medium', () {
      expect(WindowSize.forSize(const Size(673, 841)), WindowSize.medium);
      expect(WindowSize.forSize(const Size(841, 701)), WindowSize.medium);
      expect(WindowSize.forSize(const Size(820, 1180)), WindowSize.medium);
    });

    test('a tablet on its side is expanded', () {
      expect(WindowSize.forSize(const Size(1180, 820)), WindowSize.expanded);
    });

    test("the system's own column doesn't count", () {
      const duo = Size(951, 669);

      expect(WindowSize.forSize(duo, taken: 84), WindowSize.expanded);
      expect(WindowSize.forSize(duo, taken: 100), WindowSize.medium);
    });
  });
}
