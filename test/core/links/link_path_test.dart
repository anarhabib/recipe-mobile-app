import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/links/link_path.dart';
import 'package:mise/core/links/nush_site.dart';

void main() {
  String? path(String link) => LinkPath.of(Uri.parse(link));

  test('the app scheme and the website lead to the same page', () {
    expect(path('nush://r/shah-plov'), '/recipe/shah-plov');
    expect(path('nush://i/anar_h'), '/u/anar_h');
    expect(LinkPath.of(NushSite.recipe('shah-plov')), '/recipe/shah-plov');
    expect(LinkPath.of(NushSite.invite('anar_h')), '/u/anar_h');
    expect(path('nush://f/abcde23456'), '/family/join/abcde23456');
    expect(
      LinkPath.of(NushSite.family('abcde23456')),
      '/family/join/abcde23456',
    );
  });

  test('the website may add a language to the address', () {
    expect(path('https://${NushSite.host}/r/menemen?l=ru'), '/recipe/menemen');
  });

  test('links that are not ours open nothing', () {
    const links = [
      'nush://account?code=abc',
      'nush://r',
      'nush://r/a/b',
      'nush://r/..',
      'nush://r/Shah%2Fplov',
      'nush://i/a',
      'nush://f/short',
      'nush://x/shah-plov',
      'https://example.com/r/shah-plov',
      'http://${NushSite.host}/r/shah-plov',
      'https://${NushSite.host}/privacy',
    ];

    for (final link in links) {
      expect(path(link), isNull, reason: link);
    }
  });
}
