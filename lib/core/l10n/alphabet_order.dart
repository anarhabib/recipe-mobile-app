/// The Azerbaijani alphabet. By letter codes, as Dart sorts, `ç`, `ə` and
/// `ş` would come after `z`.
const _azerbaijani = 'abcçdeəfgğhxıijkqlmnoöprsştuüvyz';

/// Compares two texts by the alphabet of [languageCode], for `List.sort`.
int compareInAlphabet(String first, String second, String languageCode) {
  final firstRanks = _ranks(first, languageCode);
  final secondRanks = _ranks(second, languageCode);

  for (var i = 0; i < firstRanks.length && i < secondRanks.length; i++) {
    final order = firstRanks[i].compareTo(secondRanks[i]);
    if (order != 0) return order;
  }

  return firstRanks.length.compareTo(secondRanks.length);
}

/// Each letter as a number that grows along the alphabet. Letters that are
/// not in it, such as the space, keep their code.
List<int> _ranks(String text, String languageCode) {
  if (languageCode != 'az') {
    // By its code, the Russian ё would come after я.
    return text.toLowerCase().replaceAll('ё', 'е').codeUnits;
  }

  // Dart lowers the Azerbaijani I and İ to the wrong letters.
  final lower = text.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();

  return [
    for (final letter in lower.split(''))
      switch (_azerbaijani.indexOf(letter)) {
        -1 => letter.codeUnitAt(0),
        final place => 'a'.codeUnitAt(0) + place,
      },
  ];
}
