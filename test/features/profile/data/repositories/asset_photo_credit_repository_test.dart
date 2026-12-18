import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/data/repositories/asset_photo_credit_repository.dart';
import 'package:mise/features/profile/domain/entities/photo_credit.dart';

class _FakeBundle extends CachingAssetBundle {
  new(this.text);

  final String text;

  @override
  Future<String> loadString(String key, {bool cache = true}) async => text;

  @override
  Future<ByteData> load(String key) => throw UnimplementedError();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('CREDITS.md ships in the app', () async {
    final result = await AssetPhotoCreditRepository().credits();

    expect((result as Ok<List<PhotoCredit>>).value, isNotEmpty);
  });

  test('a broken file gives a DataFailure', () async {
    final repository = AssetPhotoCreditRepository(
      bundle: _FakeBundle('| File |\n|---|\n| egg.jpg |'),
    );

    final result = await repository.credits();

    expect((result as Err<List<PhotoCredit>>).failure, isA<DataFailure>());
  });
}
