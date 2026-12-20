import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/l10n/search_key.dart';

void main() {
  test('finds words without capitals or special letters', () {
    expect(matchesSearch('Soğan', 'sogan'), isTrue);
    expect(matchesSearch('İspanaq', 'isp'), isTrue);
    expect(matchesSearch('İspanaq', 'İsp'), isTrue);
    expect(matchesSearch('Qırmızı mərci', 'QIRMIZI'), isTrue);
    expect(matchesSearch('Варёная фасоль', 'варен'), isTrue);
  });

  test('matches the start of any word, and not the middle', () {
    expect(matchesSearch('Kərə yağı', 'yağ'), isTrue);
    expect(matchesSearch('Kərə yağı', 'kere yag'), isTrue);
    expect(matchesSearch('Soya sousu', 'su'), isFalse);
  });

  test('a hyphen separates words like a space', () {
    expect(matchesSearch('Шах-плов', 'плов'), isTrue);
    expect(matchesSearch('Шах-плов', 'шах плов'), isTrue);
    expect(matchesSearch('Tex-Mex lobya kasası', 'tex-mex'), isTrue);
  });

  test('brackets and commas separate words like a space', () {
    expect(matchesSearch('Qarabaşaq (qreçka, quru)', 'qrecka'), isTrue);
    expect(matchesSearch('Qarabaşaq (qreçka, quru)', 'qarabasaq q'), isTrue);
    expect(matchesSearch('Xurma (finik)', 'finik'), isTrue);
    expect(matchesSearch('Xurma (finik)', 'xurma (f'), isTrue);
  });

  test('an empty query matches everything', () {
    expect(matchesSearch('Duz', ''), isTrue);
    expect(matchesSearch('Duz', '  '), isTrue);
  });
}
