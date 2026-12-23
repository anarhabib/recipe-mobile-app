// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_family.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's family, or null without one. Asked for again each time a page
/// needs it: somebody else can change it. Throws the failure.

@ProviderFor(myFamily)
final myFamilyProvider = MyFamilyProvider._();

/// The user's family, or null without one. Asked for again each time a page
/// needs it: somebody else can change it. Throws the failure.

final class MyFamilyProvider
    extends $FunctionalProvider<AsyncValue<Family?>, Family?, FutureOr<Family?>>
    with $FutureModifier<Family?>, $FutureProvider<Family?> {
  /// The user's family, or null without one. Asked for again each time a page
  /// needs it: somebody else can change it. Throws the failure.
  MyFamilyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myFamilyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myFamilyHash();

  @$internal
  @override
  $FutureProviderElement<Family?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Family?> create(Ref ref) {
    return myFamily(ref);
  }
}

String _$myFamilyHash() => r'bcc8146a2631d0af04bf200918afcb9322075973';

/// What the family shares: the others' recipes, the newest first, and then
/// the user's own.

@ProviderFor(familyRecipes)
final familyRecipesProvider = FamilyRecipesProvider._();

/// What the family shares: the others' recipes, the newest first, and then
/// the user's own.

final class FamilyRecipesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe>>,
          List<Recipe>,
          FutureOr<List<Recipe>>
        >
    with $FutureModifier<List<Recipe>>, $FutureProvider<List<Recipe>> {
  /// What the family shares: the others' recipes, the newest first, and then
  /// the user's own.
  FamilyRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'familyRecipesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$familyRecipesHash();

  @$internal
  @override
  $FutureProviderElement<List<Recipe>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe>> create(Ref ref) {
    return familyRecipes(ref);
  }
}

String _$familyRecipesHash() => r'bd044c68f2d08fae62744d864801676c13fe3351';
