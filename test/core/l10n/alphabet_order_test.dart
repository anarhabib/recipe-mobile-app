import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/alphabet_order.dart';

void main() {
  List<String> sorted(List<String> words, String languageCode) {
    return [...words]
      ..sort((first, second) => compareInAlphabet(first, second, languageCode));
  }

  test('Azerbaijani letters stand in their own places', () {
    expect(
      sorted(['Zirə', 'Şüyüd', 'Əridilmiş', 'İspanaq', 'Çeri', 'Duz'], 'az'),
      ['Çeri', 'Duz', 'Əridilmiş', 'İspanaq', 'Şüyüd', 'Zirə'],
    );
    expect(sorted(['Soğan', 'Su', 'Limon', 'Laym'], 'az'), [
      'Laym',
      'Limon',
      'Soğan',
      'Su',
    ]);
  });

  test('a shorter word comes first, also before a space', () {
    expect(sorted(['Pomidor şirəsi', 'Pomidor'], 'az'), [
      'Pomidor',
      'Pomidor şirəsi',
    ]);
  });

  test('the Russian ё stands with е', () {
    expect(sorted(['Яйца', 'Ёж', 'Ель'], 'ru'), ['Ёж', 'Ель', 'Яйца']);
  });
}
