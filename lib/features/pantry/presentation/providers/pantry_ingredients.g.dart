// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_ingredients.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every ingredient the user can put into the pantry.

@ProviderFor(pantryIngredients)
final pantryIngredientsProvider = PantryIngredientsProvider._();

/// Every ingredient the user can put into the pantry.

final class PantryIngredientsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Ingredient>>,
          List<Ingredient>,
          FutureOr<List<Ingredient>>
        >
    with $FutureModifier<List<Ingredient>>, $FutureProvider<List<Ingredient>> {
  /// Every ingredient the user can put into the pantry.
  PantryIngredientsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pantryIngredientsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pantryIngredientsHash();

  @$internal
  @override
  $FutureProviderElement<List<Ingredient>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Ingredient>> create(Ref ref) {
    return pantryIngredients(ref);
  }
}

String _$pantryIngredientsHash() => r'e62fe7a04956dbc4f5ef58bbe14bafb7b33c64f3';
