// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_preferences_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user doesn't want to eat. It is health data, so it stays on the
/// phone.

@ProviderFor(FoodPreferencesStore)
final foodPreferencesStoreProvider = FoodPreferencesStoreProvider._();

/// What the user doesn't want to eat. It is health data, so it stays on the
/// phone.
final class FoodPreferencesStoreProvider
    extends $NotifierProvider<FoodPreferencesStore, FoodPreferences> {
  /// What the user doesn't want to eat. It is health data, so it stays on the
  /// phone.
  FoodPreferencesStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodPreferencesStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodPreferencesStoreHash();

  @$internal
  @override
  FoodPreferencesStore create() => FoodPreferencesStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FoodPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FoodPreferences>(value),
    );
  }
}

String _$foodPreferencesStoreHash() =>
    r'7321edf6e22e152b35d20d52ece2cd990a8ae7ca';

/// What the user doesn't want to eat. It is health data, so it stays on the
/// phone.

abstract class _$FoodPreferencesStore extends $Notifier<FoodPreferences> {
  FoodPreferences build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FoodPreferences, FoodPreferences>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FoodPreferences, FoodPreferences>,
              FoodPreferences,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
