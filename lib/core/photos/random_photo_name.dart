import 'dart:math';

const _length = 24;
const _letters = 'abcdefghijklmnopqrstuvwxyz0123456789';
final _random = Random.secure();

/// A new file name for a photo on our server. It is long, so nobody can
/// guess it.
String randomPhotoName() {
  final letters = [
    for (var index = 0; index < _length; index++)
      _letters[_random.nextInt(_letters.length)],
  ];

  return '${letters.join()}.jpg';
}
