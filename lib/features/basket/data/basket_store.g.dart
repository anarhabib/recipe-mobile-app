// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The one basket of the app. Recipe detail adds to it, the Basket shows
/// it, and the tab bar counts it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// keepAlive, because it must not be forgotten when no screen shows it.
/// Every change is saved on the phone.

@ProviderFor(BasketStore)
final basketStoreProvider = BasketStoreProvider._();

/// The one basket of the app. Recipe detail adds to it, the Basket shows
/// it, and the tab bar counts it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// keepAlive, because it must not be forgotten when no screen shows it.
/// Every change is saved on the phone.
final class BasketStoreProvider
    extends $AsyncNotifierProvider<BasketStore, List<BasketEntry>> {
  /// The one basket of the app. Recipe detail adds to it, the Basket shows
  /// it, and the tab bar counts it.
  ///
  /// It is in `data/`, not `presentation/`, so other features may use it.
  /// keepAlive, because it must not be forgotten when no screen shows it.
  /// Every change is saved on the phone.
  BasketStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketStoreHash();

  @$internal
  @override
  BasketStore create() => BasketStore();
}

String _$basketStoreHash() => r'63bfa01486e5b5988122690f6ab900c8adb49bbd';

/// The one basket of the app. Recipe detail adds to it, the Basket shows
/// it, and the tab bar counts it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// keepAlive, because it must not be forgotten when no screen shows it.
/// Every change is saved on the phone.

abstract class _$BasketStore extends $AsyncNotifier<List<BasketEntry>> {
  FutureOr<List<BasketEntry>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<BasketEntry>>, List<BasketEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<BasketEntry>>, List<BasketEntry>>,
              AsyncValue<List<BasketEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
