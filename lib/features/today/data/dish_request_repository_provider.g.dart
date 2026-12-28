// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dish_request_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where "I want this dish" goes: a name, as with a missing ingredient, into
/// the table `dish_requests`. Tests replace it.

@ProviderFor(dishRequestRepository)
final dishRequestRepositoryProvider = DishRequestRepositoryProvider._();

/// Where "I want this dish" goes: a name, as with a missing ingredient, into
/// the table `dish_requests`. Tests replace it.

final class DishRequestRepositoryProvider
    extends
        $FunctionalProvider<
          IngredientRequestRepository,
          IngredientRequestRepository,
          IngredientRequestRepository
        >
    with $Provider<IngredientRequestRepository> {
  /// Where "I want this dish" goes: a name, as with a missing ingredient, into
  /// the table `dish_requests`. Tests replace it.
  DishRequestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dishRequestRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dishRequestRepositoryHash();

  @$internal
  @override
  $ProviderElement<IngredientRequestRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IngredientRequestRepository create(Ref ref) {
    return dishRequestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IngredientRequestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IngredientRequestRepository>(value),
    );
  }
}

String _$dishRequestRepositoryHash() =>
    r'74fc4ede2368a53d69f0f829029c3da13382495e';
