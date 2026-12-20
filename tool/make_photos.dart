import 'dart:io';

import 'package:image/image.dart';

/// Makes the photos for our server in `build/catalog-photos/`, one folder per
/// `PhotoSize`, from the originals in `assets/images/recipes/`.
///
/// Run `dart run tool/make_photos.dart`, then upload both folders into the
/// `catalog-photos` bucket in Supabase.
void main() {
  final originals = Directory('assets/images/recipes')
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.jpg'));

  for (final original in originals) {
    final name = original.uri.pathSegments.last;

    _fileIn('full', name).writeAsBytesSync(original.readAsBytesSync());
    _fileIn('card', name).writeAsBytesSync(_cardOf(original));
  }
}

/// The long side of a card photo, in pixels.
const _cardSide = 720;
const _cardQuality = 75;

File _fileIn(String folder, String name) {
  return File('build/catalog-photos/$folder/$name')
    ..parent.createSync(recursive: true);
}

List<int> _cardOf(File original) {
  final photo = decodeJpg(original.readAsBytesSync());
  if (photo == null) throw FormatException('Not a JPEG', original.path);

  final isWide = photo.width >= photo.height;
  final card = copyResize(
    photo,
    width: isWide ? _cardSide : null,
    height: isWide ? null : _cardSide,
    interpolation: .average,
  );

  return encodeJpg(card, quality: _cardQuality);
}
