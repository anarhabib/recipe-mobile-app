/// Turns a `#RRGGBB` string from the data into an ARGB number, such as
/// `0xFFF4EBD3`, that a widget can pass to `Color(...)`.
///
/// Throws a [FormatException] for anything else, so bad data fails while it
/// is being read, never while a screen draws it.
int parseHexColor(String hex) {
  final digits = RegExp(r'^#([0-9a-fA-F]{6})$').firstMatch(hex)?.group(1);
  if (digits == null) {
    throw FormatException('Expected a color like #RRGGBB', hex);
  }

  return 0xFF000000 | int.parse(digits, radix: 16);
}
