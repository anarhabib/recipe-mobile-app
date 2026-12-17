import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/l10n/localized_text.dart';

void main() {
  const plov = LocalizedText(az: 'Şah plov', ru: 'Шах-плов', en: 'Shah plov');

  test('resolve gives the text in each language', () {
    expect(plov.resolve('az'), 'Şah plov');
    expect(plov.resolve('ru'), 'Шах-плов');
    expect(plov.resolve('en'), 'Shah plov');
  });

  test('a missing, empty or unknown language falls back to az', () {
    const onlyAz = LocalizedText(az: 'Qutab', ru: ' ');

    expect(onlyAz.resolve('ru'), 'Qutab');
    expect(onlyAz.resolve('en'), 'Qutab');
    expect(plov.resolve('de'), 'Şah plov');
  });

  test('fromJson reads the seed shape, with ru and en optional', () {
    final full = LocalizedText.fromJson(const {
      'az': 'Şah plov',
      'ru': 'Шах-плов',
      'en': 'Shah plov',
    });
    final onlyAz = LocalizedText.fromJson(const {'az': 'Qutab'});

    expect(full, plov);
    expect(onlyAz, const LocalizedText(az: 'Qutab'));
  });
}
