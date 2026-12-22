import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/env/meta_app.dart';
import 'package:mise/features/stories/domain/story_sharer.dart';
import 'package:share_plus/share_plus.dart';

/// Shares story pictures through the phone.
///
/// Instagram and the photos go through our own channel: `StoryShare.kt` on
/// Android and `StoryShare.swift` on iOS. No pub.dev package for Instagram
/// stories is kept up to date (roadmap 3.9).
class PhoneStorySharer implements StorySharer {
  const new();

  static const _channel = MethodChannel('nush/story_share');
  static final _log = Logger('PhoneStorySharer');

  @override
  Future<bool> toInstagram(Uint8List picture, {Uint8List? sticker}) async {
    // Instagram refuses a story without the app's Facebook App ID.
    if (MetaApp.id.isEmpty) return false;

    return await _call('instagram', {
      'picture': picture,
      'sticker': ?sticker,
      'appId': MetaApp.id,
    });
  }

  @override
  Future<bool> toOtherApp(Uint8List picture) async {
    try {
      final file = XFile.fromData(
        picture,
        mimeType: 'image/png',
        name: 'nush-story.png',
      );
      await SharePlus.instance.share(ShareParams(files: [file]));

      return true;
    } on PlatformException catch (error) {
      _log.warning('Could not open the share sheet', error);

      return false;
    }
  }

  @override
  Future<bool> save(Uint8List picture) {
    return _call('save', {'picture': picture});
  }

  Future<bool> _call(String method, Map<String, Object> arguments) async {
    try {
      return await _channel.invokeMethod<bool>(method, arguments) ?? false;
    } on PlatformException catch (error) {
      _log.warning('Story $method failed', error);

      return false;
    } on MissingPluginException {
      // An older build without the channel.
      return false;
    }
  }
}
