// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_sharer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the app shares story pictures. A provider, so tests can catch the
/// picture without a phone.

@ProviderFor(storySharer)
final storySharerProvider = StorySharerProvider._();

/// How the app shares story pictures. A provider, so tests can catch the
/// picture without a phone.

final class StorySharerProvider
    extends $FunctionalProvider<StorySharer, StorySharer, StorySharer>
    with $Provider<StorySharer> {
  /// How the app shares story pictures. A provider, so tests can catch the
  /// picture without a phone.
  StorySharerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storySharerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storySharerHash();

  @$internal
  @override
  $ProviderElement<StorySharer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StorySharer create(Ref ref) {
    return storySharer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StorySharer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StorySharer>(value),
    );
  }
}

String _$storySharerHash() => r'4e5d5a8b1576ac386452febed9a60224fc4378dc';
