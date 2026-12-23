import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/env/meta_app.dart';
import 'package:nush/features/stories/data/phone_story_sharer.dart';

const _channel = MethodChannel('nush/story_share');
final _picture = Uint8List.fromList([1, 2, 3]);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(_channel, null));

  test('Instagram gets the picture, the sticker and our App ID', () async {
    MethodCall? sent;
    messenger.setMockMethodCallHandler(_channel, (call) async {
      sent = call;

      return true;
    });

    const sharer = PhoneStorySharer();
    expect(await sharer.toInstagram(_picture, sticker: _picture), isTrue);
    expect(sent?.method, 'instagram');
    expect(sent?.arguments, {
      'picture': _picture,
      'sticker': _picture,
      'appId': MetaApp.id,
    });
  });

  test('a phone that says no, or fails, gives false', () async {
    const sharer = PhoneStorySharer();
    // Nobody answers on the channel.
    expect(await sharer.save(_picture), isFalse);

    messenger.setMockMethodCallHandler(_channel, (call) async => false);
    expect(await sharer.toInstagram(_picture), isFalse);

    messenger.setMockMethodCallHandler(
      _channel,
      (call) => throw PlatformException(code: 'broken'),
    );
    expect(await sharer.save(_picture), isFalse);
  });
}
