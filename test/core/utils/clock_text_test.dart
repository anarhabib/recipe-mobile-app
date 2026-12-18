import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/utils/clock_text.dart';

void main() {
  test('clockText shows minutes and seconds with two digits', () {
    expect(clockText(Duration.zero), '00:00');
    expect(clockText(const Duration(minutes: 7, seconds: 5)), '07:05');
    expect(clockText(const Duration(minutes: 30)), '30:00');
  });

  test('clockText keeps an hour in minutes', () {
    expect(clockText(const Duration(hours: 1)), '60:00');
  });
}
