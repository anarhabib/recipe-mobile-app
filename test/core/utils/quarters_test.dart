import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/utils/quarters.dart';

void main() {
  test('writes parts as fractions', () {
    expect(Quarters.fraction(0.75), '3/4');
    expect(Quarters.fraction(1.5), '1\u00A01/2');
    expect(Quarters.fraction(0.73), '3/4');
  });

  test('has no fraction for a whole number', () {
    expect(Quarters.fraction(2), isNull);
  });
}
