// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipes the shopping list takes its amounts from.

@ProviderFor(basketRecipes)
final basketRecipesProvider = BasketRecipesProvider._();

/// The recipes the shopping list takes its amounts from.

final class BasketRecipesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe>>,
          List<Recipe>,
          FutureOr<List<Recipe>>
        >
    with $FutureModifier<List<Recipe>>, $FutureProvider<List<Recipe>> {
  /// The recipes the shopping list takes its amounts from.
  BasketRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketRecipesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketRecipesHash();

  @$internal
  @override
  $FutureProviderElement<List<Recipe>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe>> create(Ref ref) {
    return basketRecipes(ref);
  }
}

String _$basketRecipesHash() => r'e4422151f9c811d008faa7a9b2ee0be732a7cc2c';

/// The app's one shopping list, or null until the basket and the recipes are
/// loaded. The Basket shows it and the badges count it, so they always agree.

@ProviderFor(shoppingList)
final shoppingListProvider = ShoppingListProvider._();

/// The app's one shopping list, or null until the basket and the recipes are
/// loaded. The Basket shows it and the badges count it, so they always agree.

final class ShoppingListProvider
    extends
        $FunctionalProvider<
          List<ShoppingItem>?,
          List<ShoppingItem>?,
          List<ShoppingItem>?
        >
    with $Provider<List<ShoppingItem>?> {
  /// The app's one shopping list, or null until the basket and the recipes are
  /// loaded. The Basket shows it and the badges count it, so they always agree.
  ShoppingListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shoppingListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shoppingListHash();

  @$internal
  @override
  $ProviderElement<List<ShoppingItem>?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ShoppingItem>? create(Ref ref) {
    return shoppingList(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ShoppingItem>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ShoppingItem>?>(value),
    );
  }
}

String _$shoppingListHash() => r'4ebb7e1d4978f7d78bfb0ad1df38cb409f2b8424';

/// How many things are still to buy: the number on the basket icons. An
/// ingredient that three recipes need counts once, and the user's own things
/// count too.

@ProviderFor(basketCount)
final basketCountProvider = BasketCountProvider._();

/// How many things are still to buy: the number on the basket icons. An
/// ingredient that three recipes need counts once, and the user's own things
/// count too.

final class BasketCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// How many things are still to buy: the number on the basket icons. An
  /// ingredient that three recipes need counts once, and the user's own things
  /// count too.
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

String _$basketCountHash() => r'4a3ea6c62c576eb18efe700d399baf3d2cdd9dff';
