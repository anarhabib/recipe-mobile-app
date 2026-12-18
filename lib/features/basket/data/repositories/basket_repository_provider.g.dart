// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the app gets the basket and saves it: on the phone.

@ProviderFor(basketRepository)
final basketRepositoryProvider = BasketRepositoryProvider._();

/// Where the app gets the basket and saves it: on the phone.

final class BasketRepositoryProvider
    extends
        $FunctionalProvider<
          BasketRepository,
          BasketRepository,
          BasketRepository
        >
    with $Provider<BasketRepository> {
  /// Where the app gets the basket and saves it: on the phone.
  BasketRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketRepositoryHash();

  @$internal
  @override
  $ProviderElement<BasketRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BasketRepository create(Ref ref) {
    return basketRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BasketRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BasketRepository>(value),
    );
  }
}

String _$basketRepositoryHash() => r'01f87c645d1e7a8346c37bb5fadf684d65b4f391';
