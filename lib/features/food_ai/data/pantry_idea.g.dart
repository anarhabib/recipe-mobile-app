// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_idea.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A meal from what is at home. It asks the AI once, when the page opens;
/// invalidating it asks for another idea. Throws the failure.

@ProviderFor(pantryIdea)
final pantryIdeaProvider = PantryIdeaProvider._();

/// A meal from what is at home. It asks the AI once, when the page opens;
/// invalidating it asks for another idea. Throws the failure.

final class PantryIdeaProvider
    extends
        $FunctionalProvider<AsyncValue<IdeaMeal>, IdeaMeal, FutureOr<IdeaMeal>>
    with $FutureModifier<IdeaMeal>, $FutureProvider<IdeaMeal> {
  /// A meal from what is at home. It asks the AI once, when the page opens;
  /// invalidating it asks for another idea. Throws the failure.
  PantryIdeaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pantryIdeaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pantryIdeaHash();

  @$internal
  @override
  $FutureProviderElement<IdeaMeal> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<IdeaMeal> create(Ref ref) {
    return pantryIdea(ref);
  }
}

String _$pantryIdeaHash() => r'7e494ced5b1716205f20e7cbbeda01247693a011';
