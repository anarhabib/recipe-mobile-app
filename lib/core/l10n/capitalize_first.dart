/// [text] with a capital first letter, for texts that start a line, such as
/// a date that `intl` writes in lower case.
///
/// Dart's `toUpperCase` turns `i` into `I` in every language, but the
/// Azerbaijani capital is `İ`.
String capitalizeFirst(String text, String languageCode) {
  if (text.isEmpty) return text;

  final first = text[0];
  final capital = languageCode == 'az' && first == 'i'
      ? 'İ'
      : first.toUpperCase();

  return '$capital${text.substring(1)}';
}
