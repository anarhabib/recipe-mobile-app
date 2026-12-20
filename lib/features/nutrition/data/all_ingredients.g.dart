// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_ingredients.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every ingredient the server has, for own meals. They come with the
/// recipes, so this asks the server nothing more. Throws the failure when
/// they can't be read.

@ProviderFor(allIngredients)
final allIngredientsProvider = AllIngredientsProvider._();

/// Every ingredient the server has, for own meals. They come with the
/// recipes, so this asks the server nothing more. Throws the failure when
/// they can't be read.

final class AllIngredientsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Ingredient>>,
          List<Ingredient>,
          FutureOr<List<Ingredient>>
        >
    with $FutureModifier<List<Ingredient>>, $FutureProvider<List<Ingredient>> {
  /// Every ingredient the server has, for own meals. They come with the
  /// recipes, so this asks the server nothing more. Throws the failure when
  /// they can't be read.
  AllIngredientsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allIngredientsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allIngredientsHash();

  @$internal
  @override
  $FutureProviderElement<List<Ingredient>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Ingredient>> create(Ref ref) {
    return allIngredients(ref);
  }
}

String _$allIngredientsHash() => r'42ac148b9608b0ef1fd9c58b8cfc7ecc948b5186';
