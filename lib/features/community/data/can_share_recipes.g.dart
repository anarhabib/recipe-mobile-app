// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'can_share_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the user can show their recipes to followers. Without a `@name`
/// nobody can follow them.

@ProviderFor(canShareRecipes)
final canShareRecipesProvider = CanShareRecipesProvider._();

/// Whether the user can show their recipes to followers. Without a `@name`
/// nobody can follow them.

final class CanShareRecipesProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the user can show their recipes to followers. Without a `@name`
  /// nobody can follow them.
  CanShareRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canShareRecipesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canShareRecipesHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canShareRecipes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canShareRecipesHash() => r'ba2f2e1b085b17718ab71338f35e49054464d4b2';
