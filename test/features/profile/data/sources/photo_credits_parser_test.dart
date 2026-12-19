import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/profile/data/repositories/asset_photo_credit_repository.dart';
import 'package:mise/features/profile/data/sources/photo_credits_parser.dart';

import '../../../../assets/seed/seed_json.dart';

const _header = '''
# Title with a | bar

| File | Original on Commons | Author | License |
|---|---|---|---|
''';

const _license = '[CC0](https://creativecommons.org/publicdomain/zero/1.0/)';

/// Where the photos come from. All of them state the license on the page.
const _photoSites = {
  'commons.wikimedia.org',
  'www.flickr.com',
  'wordpress.org',
};

void main() {
  group('PhotoCreditsParser', () {
    test('reads a row, with brackets inside the link and the author', () {
      final credits = PhotoCreditsParser.parse(
        '$_header'
        '| egg.jpg | [Egg (1).jpg](https://a.org/Egg_(1).jpg) '
        '| Aron (عارون) | $_license |\n'
        '\nNotes: not a row.',
      );

      final credit = credits.single;
      expect(credit.image, 'assets/images/recipes/egg.jpg');
      expect(credit.originalTitle, 'Egg (1).jpg');
      expect('${credit.originalLink}', 'https://a.org/Egg_(1).jpg');
      expect(credit.author, 'Aron (عارون)');
      expect(credit.license, 'CC0');
      expect(credit.licenseLink.host, 'creativecommons.org');
    });

    for (final (problem, row) in [
      ('a missing column', '| egg.jpg | [Egg](https://a.org/Egg) | Aron |'),
      ('no author', '| egg.jpg | [Egg](https://a.org/Egg) |  | $_license |'),
      ('no link', '| egg.jpg | Egg.jpg | Aron | $_license |'),
      ('a plain license', '| egg.jpg | [Egg](https://a.org) | Aron | CC0 |'),
    ]) {
      test('refuses a row with $problem', () {
        expect(
          () => PhotoCreditsParser.parse('$_header$row'),
          throwsFormatException,
        );
      });
    }

    test('the real file credits every recipe photo once', () async {
      final text = File(AssetPhotoCreditRepository.creditsPath)
          .readAsStringSync();
      final recipes = listOf(await loadSeed(), 'recipes');

      final credits = PhotoCreditsParser.parse(text);

      expect(
        credits.map((credit) => credit.image),
        unorderedEquals(recipes.map((recipe) => recipe['image'])),
      );
      for (final credit in credits) {
        expect(credit.originalLink.scheme, 'https');
        expect(_photoSites, contains(credit.originalLink.host));
        expect(credit.licenseLink.scheme, 'https');
        expect(credit.licenseLink.host, 'creativecommons.org');
      }
    });
  });
}
