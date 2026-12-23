import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/capitalize_first.dart';

void main() {
  test('makes the first letter a capital', () {
    expect(capitalizeFirst('четверг, 17 декабря', 'ru'), 'Четверг, 17 декабря');
  });

  test('keeps the two Azerbaijani letters i and ı apart', () {
    expect(capitalizeFirst('istiot', 'az'), 'İstiot');
    expect(capitalizeFirst('ılıq', 'az'), 'Ilıq');
    expect(capitalizeFirst('ice', 'en'), 'Ice');
  });

  test('leaves a digit or an empty text alone', () {
    expect(capitalizeFirst('18 dekabr', 'az'), '18 dekabr');
    expect(capitalizeFirst('', 'az'), '');
  });
}
