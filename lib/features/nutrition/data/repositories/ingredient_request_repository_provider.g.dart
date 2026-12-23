// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_request_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where requests for missing ingredients go. Tests replace it, because they
/// have no internet.

@ProviderFor(ingredientRequestRepository)
final ingredientRequestRepositoryProvider =
    IngredientRequestRepositoryProvider._();

/// Where requests for missing ingredients go. Tests replace it, because they
/// have no internet.

final class IngredientRequestRepositoryProvider
    extends
        $FunctionalProvider<
          IngredientRequestRepository,
          IngredientRequestRepository,
          IngredientRequestRepository
        >
    with $Provider<IngredientRequestRepository> {
  /// Where requests for missing ingredients go. Tests replace it, because they
  /// have no internet.
  IngredientRequestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ingredientRequestRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ingredientRequestRepositoryHash();

  @$internal
  @override
  $ProviderElement<IngredientRequestRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IngredientRequestRepository create(Ref ref) {
    return ingredientRequestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IngredientRequestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IngredientRequestRepository>(value),
    );
  }
}

String _$ingredientRequestRepositoryHash() =>
    r'c2deaa9e065b9e7ca0e8ac154f20408f8dbc611d';
