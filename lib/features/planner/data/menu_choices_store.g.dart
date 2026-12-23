// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_choices_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's choices for the week menu, saved on the phone for the next
/// one.

@ProviderFor(MenuChoicesStore)
final menuChoicesStoreProvider = MenuChoicesStoreProvider._();

/// The user's choices for the week menu, saved on the phone for the next
/// one.
final class MenuChoicesStoreProvider
    extends $NotifierProvider<MenuChoicesStore, MenuChoices> {
  /// The user's choices for the week menu, saved on the phone for the next
  /// one.
  MenuChoicesStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuChoicesStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuChoicesStoreHash();

  @$internal
  @override
  MenuChoicesStore create() => MenuChoicesStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MenuChoices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MenuChoices>(value),
    );
  }
}

String _$menuChoicesStoreHash() => r'5fa59572554d9b93f976f13641a6233f577a45d5';

/// The user's choices for the week menu, saved on the phone for the next
/// one.

abstract class _$MenuChoicesStore extends $Notifier<MenuChoices> {
  MenuChoices build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MenuChoices, MenuChoices>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MenuChoices, MenuChoices>,
              MenuChoices,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
