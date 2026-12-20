// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_profile_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's body, or null until they tell it.
///
/// Only on this phone, on purpose: it is health data, and the account needs
/// only the goals made from it.

@ProviderFor(BodyProfileStore)
final bodyProfileStoreProvider = BodyProfileStoreProvider._();

/// The user's body, or null until they tell it.
///
/// Only on this phone, on purpose: it is health data, and the account needs
/// only the goals made from it.
final class BodyProfileStoreProvider
    extends $NotifierProvider<BodyProfileStore, BodyProfile?> {
  /// The user's body, or null until they tell it.
  ///
  /// Only on this phone, on purpose: it is health data, and the account needs
  /// only the goals made from it.
  BodyProfileStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bodyProfileStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bodyProfileStoreHash();

  @$internal
  @override
  BodyProfileStore create() => BodyProfileStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BodyProfile? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BodyProfile?>(value),
    );
  }
}

String _$bodyProfileStoreHash() => r'0257047239f2ae275382a891a72bfc4aa873656f';

/// The user's body, or null until they tell it.
///
/// Only on this phone, on purpose: it is health data, and the account needs
/// only the goals made from it.

abstract class _$BodyProfileStore extends $Notifier<BodyProfile?> {
  BodyProfile? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BodyProfile?, BodyProfile?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BodyProfile?, BodyProfile?>,
              BodyProfile?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
