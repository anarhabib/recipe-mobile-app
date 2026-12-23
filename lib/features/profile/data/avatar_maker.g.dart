// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_maker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A provider, because tests have no second thread to do it on.

@ProviderFor(avatarMaker)
final avatarMakerProvider = AvatarMakerProvider._();

/// A provider, because tests have no second thread to do it on.

final class AvatarMakerProvider
    extends $FunctionalProvider<AvatarMaker, AvatarMaker, AvatarMaker>
    with $Provider<AvatarMaker> {
  /// A provider, because tests have no second thread to do it on.
  AvatarMakerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarMakerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarMakerHash();

  @$internal
  @override
  $ProviderElement<AvatarMaker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AvatarMaker create(Ref ref) {
    return avatarMaker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AvatarMaker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AvatarMaker>(value),
    );
  }
}

String _$avatarMakerHash() => r'b2ef85c5830d8fa62c8921969805a175d90f4b32';
