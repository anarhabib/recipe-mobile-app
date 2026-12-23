import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:nush/core/photos/long_kept_files.dart';

void main() {
  test('a photo is kept for weeks, although the server says an hour', () async {
    final client = MockClient(
      (request) async => Response(
        'photo',
        200,
        headers: {
          'cache-control': 'public, max-age=3600',
          'etag': request.headers['if-none-match'] ?? '',
        },
      ),
    );

    final photo = await LongKeptFiles(client).get(
      'https://example.com/card/plov.jpg?v=2',
      headers: {'if-none-match': 'abc'},
    );

    final kept = photo.validTill.difference(DateTime.now());
    expect(kept, greaterThan(const Duration(days: 29)));
    expect(photo.eTag, 'abc');
  });
}
