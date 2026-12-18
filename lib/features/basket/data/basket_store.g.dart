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

String _$basketStoreHash() => r'045339df3f139c895c6052a47b527bfac97f40ad';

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

/// How many things are still to buy: the number on the basket icons.

@ProviderFor(basketCount)
final basketCountProvider = BasketCountProvider._();

/// How many things are still to buy: the number on the basket icons.

final class BasketCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// How many things are still to buy: the number on the basket icons.
  BasketCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return basketCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$basketCountHash() => r'e1ab28a9780531b7d7c2f42f90e57aa9614b23fe';
