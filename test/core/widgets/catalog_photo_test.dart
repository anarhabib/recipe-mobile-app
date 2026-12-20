import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/photos/photo_attempt.dart';
import 'package:mise/core/photos/photo_source.dart';
import 'package:mise/core/widgets/catalog_photo.dart';

import '../../app/failing_photos.dart';

void main() {
  late FailingPhotos photos;

  setUp(() {
    photos = FailingPhotos({'plov.jpg', 'dolma.jpg'});
    PaintingBinding.instance.imageCache.clear();
  });

  Widget photo(String? file) {
    return Expanded(
      child: CatalogPhoto(
        file: file,
        standIn: ({required isMissing}) => Text('$file $isMissing'),
      ),
    );
  }

  Future<void> pumpPhotos(WidgetTester tester, List<String?> files) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [photoSourceProvider.overrideWithValue(photos.photo)],
        child: Directionality(
          textDirection: .ltr,
          child: Column(children: [for (final file in files) photo(file)]),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('a missing photo is tried again after growing waits', (
    tester,
  ) async {
    await pumpPhotos(tester, ['plov.jpg']);
    expect(find.text('plov.jpg true'), findsOneWidget);
    expect(photos.failures, 1);

    for (final (index, wait) in PhotoAttempt.waits.indexed) {
      await tester.pump(wait - const Duration(seconds: 1));
      expect(photos.failures, index + 1);

      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(photos.failures, index + 2);
      expect(find.text('plov.jpg true'), findsOneWidget);
    }
  });

  testWidgets('the photo fades in when it comes, and the tries end', (
    tester,
  ) async {
    await pumpPhotos(tester, ['plov.jpg', 'dolma.jpg', 'qutab.jpg']);
    expect(photos.failures, 2);

    photos.missing.clear();
    await tester.pump(PhotoAttempt.waits.first);
    await tester.pumpAndSettle();

    expect(find.byType(RawImage), findsNWidgets(3));
    for (final image in tester.widgetList<RawImage>(find.byType(RawImage))) {
      expect(image.image, isNotNull);
    }
    await tester.pump(const Duration(minutes: 5));
    expect(photos.failures, 2);
  });

  testWidgets('without a photo the stand-in is there at once', (tester) async {
    await pumpPhotos(tester, [null]);

    expect(find.text('null true'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });
}
