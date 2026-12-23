import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/theme/app_radii.dart';

void main() {
  group('AppRadii.concentric', () {
    test('adds the gap to the inner radius', () {
      expect(
        AppRadii.concentric(AppRadii.tileSmall, 11),
        const BorderRadius.all(Radius.circular(23)),
      );
    });

    test('a zero gap keeps the inner radius', () {
      expect(AppRadii.concentric(AppRadii.tile, 0), AppRadii.tile);
    });
  });
}
