import 'dart:typed_data';

import 'package:nush/features/stories/domain/story_sharer.dart';

/// Remembers which way each picture was shared, instead of leaving the app.
class FakeStorySharer implements StorySharer {
  new({this.hasInstagram = true, this.canSave = true});

  final bool hasInstagram;
  final bool canSave;

  /// `instagram`, `other` and `save`, in the order they were asked for.
  final List<String> calls = [];
  Uint8List? picture;
  Uint8List? sticker;

  @override
  Future<bool> toInstagram(Uint8List picture, {Uint8List? sticker}) {
    this.sticker = sticker;

    return _remember('instagram', picture, works: hasInstagram);
  }

  @override
  Future<bool> toOtherApp(Uint8List picture) {
    return _remember('other', picture, works: true);
  }

  @override
  Future<bool> save(Uint8List picture) {
    return _remember('save', picture, works: canSave);
  }

  Future<bool> _remember(
    String way,
    Uint8List picture, {
    required bool works,
  }) async {
    calls.add(way);
    this.picture = picture;

    return works;
  }
}
