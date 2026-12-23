// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The ingredients the user has at home, by id, without amounts. Saved on
/// the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.

@ProviderFor(PantryStore)
final pantryStoreProvider = PantryStoreProvider._();

/// The ingredients the user has at home, by id, without amounts. Saved on
/// the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
final class PantryStoreProvider
    extends $NotifierProvider<PantryStore, Map<String, PantryItem>> {
  /// The ingredients the user has at home, by id, without amounts. Saved on
  /// the phone.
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
  Override overrideWithValue(Map<String, PantryItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, PantryItem>>(value),
    );
  }
}

String _$pantryStoreHash() => r'65d2cdcfe5d17057c2af41cce7c907dbeac3c88f';

/// The ingredients the user has at home, by id, without amounts. Saved on
/// the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.

abstract class _$PantryStore extends $Notifier<Map<String, PantryItem>> {
  Map<String, PantryItem> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<Map<String, PantryItem>, Map<String, PantryItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, PantryItem>, Map<String, PantryItem>>,
              Map<String, PantryItem>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
