// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads one recipe for Recipe detail and keeps what the user changes on
/// it: servings, ingredients at home, and the basket button.
///
/// One controller per recipe id. It is dropped when the screen closes, so
/// the next visit starts fresh until Phase 3 saves these.

@ProviderFor(RecipeDetailController)
final recipeDetailControllerProvider = RecipeDetailControllerFamily._();

/// Loads one recipe for Recipe detail and keeps what the user changes on
/// it: servings, ingredients at home, and the basket button.
///
/// One controller per recipe id. It is dropped when the screen closes, so
/// the next visit starts fresh until Phase 3 saves these.
final class RecipeDetailControllerProvider
    extends $AsyncNotifierProvider<RecipeDetailController, RecipeDetailState> {
  /// Loads one recipe for Recipe detail and keeps what the user changes on
  /// it: servings, ingredients at home, and the basket button.
  ///
  /// One controller per recipe id. It is dropped when the screen closes, so
  /// the next visit starts fresh until Phase 3 saves these.
  RecipeDetailControllerProvider._({
    required RecipeDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recipeDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recipeDetailControllerHash();

  @override
  String toString() {
    return r'recipeDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RecipeDetailController create() => RecipeDetailController();

  @override
  bool operator ==(Object other) {
    return other is RecipeDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeDetailControllerHash() =>
    r'38ef3a93bb0baa1c3699a13a269118dfcafb1a0e';

/// Loads one recipe for Recipe detail and keeps what the user changes on
/// it: servings, ingredients at home, and the basket button.
///
/// One controller per recipe id. It is dropped when the screen closes, so
/// the next visit starts fresh until Phase 3 saves these.

final class RecipeDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RecipeDetailController,
          AsyncValue<RecipeDetailState>,
          RecipeDetailState,
          FutureOr<RecipeDetailState>,
          String
        > {
  RecipeDetailControllerFamily._()
    : super(
        retry: null,
        name: r'recipeDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Loads one recipe for Recipe detail and keeps what the user changes on
  /// it: servings, ingredients at home, and the basket button.
  ///
  /// One controller per recipe id. It is dropped when the screen closes, so
  /// the next visit starts fresh until Phase 3 saves these.

  RecipeDetailControllerProvider call(String recipeId) =>
      RecipeDetailControllerProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'recipeDetailControllerProvider';
}

/// Loads one recipe for Recipe detail and keeps what the user changes on
/// it: servings, ingredients at home, and the basket button.
///
/// One controller per recipe id. It is dropped when the screen closes, so
/// the next visit starts fresh until Phase 3 saves these.

abstract class _$RecipeDetailController
    extends $AsyncNotifier<RecipeDetailState> {
  late final _$args = ref.$arg as String;
  String get recipeId => _$args;

  FutureOr<RecipeDetailState> build(String recipeId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<RecipeDetailState>, RecipeDetailState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RecipeDetailState>, RecipeDetailState>,
              AsyncValue<RecipeDetailState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
