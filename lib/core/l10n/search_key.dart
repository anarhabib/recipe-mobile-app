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

/// Dart writes the lower case of `İ` as `i` and this separate dot.
const _combiningDot = '\u0307';

/// [text] as search compares it: lower case, without the special letters of
/// Azerbaijani, so `sogan` finds `Soğan` and `isp` finds `İspanaq`. A hyphen
/// counts as a space, so `плов` finds `Шах-плов`.
String searchKey(String text) {
  final lower = text
      .replaceAll('-', ' ')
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
