/// Letters that are written as a simpler one when typing fast.
const _simpler = {
  'ə': 'e',
  'ı': 'i',
  'ö': 'o',
  'ü': 'u',
  'ğ': 'g',
  'ş': 's',
  'ç': 'c',
  'ё': 'е',
};

/// What stands between words, also several in a row.
final _separators = RegExp(r'[-(),\s]+');

/// Dart writes the lower case of `İ` as `i` and this separate dot.
const _combiningDot = '\u0307';

/// [text] as search compares it: lower case, without the special letters of
/// Azerbaijani, so `sogan` finds `Soğan` and `isp` finds `İspanaq`.
/// Hyphens, brackets and commas count as spaces, so `плов` finds `Шах-плов`
/// and `romen` finds `Kahı (romen)`.
String searchKey(String text) {
  final lower = text
      .replaceAll(_separators, ' ')
      .trim()
      .toLowerCase()
      .replaceAll(_combiningDot, '');

  return lower.split('').map((letter) => _simpler[letter] ?? letter).join();
}

/// Whether a word in [text] starts with [query]. An empty query matches
/// everything.
bool matchesSearch(String text, String query) {
  return ' ${searchKey(text)}'.contains(' ${searchKey(query)}');
}
