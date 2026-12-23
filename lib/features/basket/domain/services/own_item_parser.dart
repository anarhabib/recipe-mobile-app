import 'package:nush/core/l10n/search_key.dart';
import 'package:nush/features/basket/domain/entities/own_amount.dart';
import 'package:nush/features/basket/domain/entities/own_item.dart';

/// Reads what the user typed, such as `2 çörək` or `süd 1 l`.
///
/// The amount may stand before or after the name, and may be missing. What
/// isn't clearly an amount stays in the name, so nothing typed is lost.
abstract final class OwnItemParser {
  /// A number without a unit is a count only up to here. A bigger one is
  /// part of the name, such as in `batareya 2032`.
  static const _maxCount = 99;

  static final _amount = RegExp(
    r'^(\d{1,5}(?:[.,]\d{1,3})?) ?(\p{L}*)\.?$',
    unicode: true,
  );
  static final _letter = RegExp(r'\p{L}', unicode: true);
  static final _spaces = RegExp(r'\s+');

  // As `searchKey` writes them: `ədəd` is here as `eded`.
  static const Map<OwnUnit, String> _units = {
    OwnUnit.piece: 'eded dene шт штук штука штуки pc pcs piece pieces',
    OwnUnit.pack:
        'paket пакет пакета пакетов пачка пачки пачек '
        'упаковка упаковки упаковок уп pack packs',
    OwnUnit.gram: 'q qr qram г гр грамм грамма граммов g gr gram grams',
    OwnUnit.kilogram: 'kq kilo kiloqram кг кило килограмм kg',
    OwnUnit.millilitre: 'ml мл',
    OwnUnit.litre: 'l lt litr л литр литра литров liter liters litre litres',
  };

  static final Map<String, OwnUnit> _unitsByWord = {
    for (final MapEntry(key: unit, value: words) in _units.entries)
      for (final word in words.split(' ')) word: unit,
  };

  static OwnItem parse(String text) {
    final words = text.trim().split(_spaces);

    // An amount with its unit, `1 l`, is surer than only a number, so
    // `7 Up 1 l` is one litre of 7 Up.
    for (final length in [2, 1]) {
      if (words.length <= length) continue;

      final end = words.length - length;
      final item =
          _item(words.sublist(0, length), words.sublist(length)) ??
          _item(words.sublist(end), words.sublist(0, end));
      if (item != null) return item;
    }

    return OwnItem(name: words.join(' '));
  }

  static OwnItem? _item(List<String> amountWords, List<String> nameWords) {
    final name = nameWords.join(' ');
    // `2 kq` alone has no name, only a unit.
    if (!_letter.hasMatch(name) || _unitOf(name) != null) return null;

    final amount = _amountOf(amountWords.join(' '));

    return amount == null ? null : OwnItem(name: name, amount: amount);
  }

  static OwnAmount? _amountOf(String text) {
    final match = _amount.firstMatch(text);
    final value = double.tryParse(match?[1]?.replaceAll(',', '.') ?? '');
    if (value == null || value <= 0) return null;

    final word = match?[2] ?? '';
    if (word.isEmpty) {
      return value > _maxCount ? null : OwnAmount(value, OwnUnit.piece);
    }

    final unit = _unitOf(word);

    return unit == null ? null : OwnAmount(value, unit);
  }

  static OwnUnit? _unitOf(String word) => _unitsByWord[searchKey(word)];
}
