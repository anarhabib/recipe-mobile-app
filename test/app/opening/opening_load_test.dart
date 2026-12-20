import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/opening/opening_load.dart';

void main() {
  test('one or two missing photos do not stop the app', () {
    expect(OpeningLoad.hasEnough(wanted: 12, loaded: 12), isTrue);
    expect(OpeningLoad.hasEnough(wanted: 12, loaded: 10), isTrue);
    expect(OpeningLoad.hasEnough(wanted: 12, loaded: 9), isFalse);
  });

  test('a screen of few photos needs most of them', () {
    expect(OpeningLoad.hasEnough(wanted: 3, loaded: 2), isTrue);
    expect(OpeningLoad.hasEnough(wanted: 3, loaded: 1), isFalse);
    expect(OpeningLoad.hasEnough(wanted: 1, loaded: 0), isFalse);
  });

  test('a screen without photos opens, but not before that is known', () {
    expect(OpeningLoad.hasEnough(wanted: 0, loaded: 0), isTrue);
    expect(OpeningLoad().isEnough, isFalse);
  });
}
