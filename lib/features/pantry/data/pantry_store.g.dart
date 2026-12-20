// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The ids of the ingredients the user has at home, without amounts. Saved
/// on the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.

@ProviderFor(PantryStore)
final pantryStoreProvider = PantryStoreProvider._();

/// The ids of the ingredients the user has at home, without amounts. Saved
/// on the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
final class PantryStoreProvider
    extends $NotifierProvider<PantryStore, Set<String>> {
  /// The ids of the ingredients the user has at home, without amounts. Saved
  /// on the phone.
  ///
  /// It is in `data/`, not `presentation/`, so other features may use it.
  PantryStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pantryStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pantryStoreHash();

  @$internal
  @override
  PantryStore create() => PantryStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$pantryStoreHash() => r'7ecd02be30eca5ec3dd3f8d07e9154f8556fe9e5';

/// The ids of the ingredients the user has at home, without amounts. Saved
/// on the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.

abstract class _$PantryStore extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
