// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_story_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The "Bunu sınamalısan" card of one recipe.

@ProviderFor(recipeStory)
final recipeStoryProvider = RecipeStoryFamily._();

/// The "Bunu sınamalısan" card of one recipe.

final class RecipeStoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<RecipeStory>,
          RecipeStory,
          FutureOr<RecipeStory>
        >
    with $FutureModifier<RecipeStory>, $FutureProvider<RecipeStory> {
  /// The "Bunu sınamalısan" card of one recipe.
  RecipeStoryProvider._({
    required RecipeStoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recipeStoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recipeStoryHash();

  @override
  String toString() {
    return r'recipeStoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RecipeStory> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RecipeStory> create(Ref ref) {
    final argument = this.argument as String;
    return recipeStory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeStoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeStoryHash() => r'b6e15c69f48c305cd38572b6fde3c274d4eac2c3';

/// The "Bunu sınamalısan" card of one recipe.

final class RecipeStoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RecipeStory>, String> {
  RecipeStoryFamily._()
    : super(
        retry: null,
        name: r'recipeStoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The "Bunu sınamalısan" card of one recipe.

  RecipeStoryProvider call(String recipeId) =>
      RecipeStoryProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'recipeStoryProvider';
}
