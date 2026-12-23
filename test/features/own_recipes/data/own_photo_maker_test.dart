import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:mise/features/own_recipes/data/own_photo_maker.dart';

void main() {
  testWidgets('a photo is made small, upright and without its place', (
    tester,
  ) async {
    final big = images.Image(width: 2000, height: 1000);
    // 6 means the phone was held upright.
    big.exif.imageIfd.orientation = 6;
    big.exif.gpsIfd['GPSLatitudeRef'] = 'N';

    final small = await tester.runAsync(
      () => makeOwnPhoto(images.encodeJpg(big)),
    );
    final photo = images.decodeJpg(small!)!;

    expect((photo.width, photo.height), (540, 1080));
    expect(photo.exif.isEmpty, isTrue);
  });
}
