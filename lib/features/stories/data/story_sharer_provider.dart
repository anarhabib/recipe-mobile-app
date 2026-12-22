import 'package:mise/features/stories/data/phone_story_sharer.dart';
import 'package:mise/features/stories/domain/story_sharer.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'story_sharer_provider.g.dart';

/// How the app shares story pictures. A provider, so tests can catch the
/// picture without a phone.
@riverpod
StorySharer storySharer(Ref ref) => const PhoneStorySharer();
