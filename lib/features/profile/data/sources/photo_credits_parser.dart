import 'package:mise/features/profile/domain/entities/photo_credit.dart';

/// Reads the table in `assets/images/recipes/CREDITS.md`.
///
/// A row looks like this:
/// `| plov.jpg | [Plov.JPG](https://…) | Tubus | [CC BY-SA 4.0](https://…) |`
abstract final class PhotoCreditsParser {
  static const photoFolder = 'assets/images/recipes';

  static const _columns = 4;

  /// The column names and the `|---|` line under them.
  static const _headerLines = 2;

  /// A markdown link that fills its whole cell. The `$` at the end matters:
  /// a link can have brackets inside, such as `…/Menemen_(496).jpg`.
  static final _link = RegExp(r'^\[(.+)\]\((\S+)\)$');

  /// Throws a [FormatException] when a row isn't the shape above, so a
  /// missing credit is never hidden.
  static List<PhotoCredit> parse(String markdown) {
    final rows = markdown
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.startsWith('|'))
        .skip(_headerLines);

    return List.unmodifiable(rows.map(_parseRow));
  }

  static PhotoCredit _parseRow(String row) {
    // The row starts and ends with a bar, so the first and last parts are
    // empty.
    final parts = row.split('|');
    final cells = [
      for (final part in parts.sublist(1, parts.length - 1)) part.trim(),
    ];
    if (cells.length != _columns || cells.any((cell) => cell.isEmpty)) {
      throw FormatException('A credit needs $_columns filled cells', row);
    }

    final [file, original, author, license] = cells;
    final (originalTitle, originalLink) = _parseLink(original);
    final (licenseName, licenseLink) = _parseLink(license);

    return PhotoCredit(
      image: '$photoFolder/$file',
      originalTitle: originalTitle,
      originalLink: originalLink,
      author: author,
      license: licenseName,
      licenseLink: licenseLink,
    );
  }

  static (String, Uri) _parseLink(String cell) {
    final match = _link.firstMatch(cell);
    final text = match?.group(1);
    final address = match?.group(2);
    if (text == null || address == null) {
      throw FormatException('Expected a [text](link) cell', cell);
    }

    return (text, Uri.parse(address));
  }
}
