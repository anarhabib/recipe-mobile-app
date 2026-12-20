// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The internet the first time, the phone after that: the photo is kept with
/// the dish photos and within the same limit. Tests replace it.

@ProviderFor(avatarSource)
final avatarSourceProvider = AvatarSourceProvider._();

/// The internet the first time, the phone after that: the photo is kept with
/// the dish photos and within the same limit. Tests replace it.

final class AvatarSourceProvider
    extends $FunctionalProvider<AvatarSource, AvatarSource, AvatarSource>
    with $Provider<AvatarSource> {
  /// The internet the first time, the phone after that: the photo is kept with
  /// the dish photos and within the same limit. Tests replace it.
  AvatarSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarSourceHash();

  @$internal
  @override
  $ProviderElement<AvatarSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AvatarSource create(Ref ref) {
    return avatarSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AvatarSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AvatarSource>(value),
    );
  }
}

String _$avatarSourceHash() => r'ef18e5457fe7e7ca1d37fc21c02f29930a54072f';
