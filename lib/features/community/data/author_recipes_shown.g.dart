// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_recipes_shown.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipes on the profile of the user with [authorId], the newest first.
/// The user's own profile ([isMe]) shows what their followers see.

@ProviderFor(authorRecipesShown)
final authorRecipesShownProvider = AuthorRecipesShownFamily._();

/// The recipes on the profile of the user with [authorId], the newest first.
/// The user's own profile ([isMe]) shows what their followers see.

final class AuthorRecipesShownProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe>>,
          List<Recipe>,
          FutureOr<List<Recipe>>
        >
    with $FutureModifier<List<Recipe>>, $FutureProvider<List<Recipe>> {
  /// The recipes on the profile of the user with [authorId], the newest first.
  /// The user's own profile ([isMe]) shows what their followers see.
  AuthorRecipesShownProvider._({
    required AuthorRecipesShownFamily super.from,
    required (String, {bool isMe}) super.argument,
  }) : super(
         retry: null,
         name: r'authorRecipesShownProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$authorRecipesShownHash();

  @override
  String toString() {
    return r'authorRecipesShownProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<Recipe>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe>> create(Ref ref) {
    final argument = this.argument as (String, {bool isMe});
    return authorRecipesShown(ref, argument.$1, isMe: argument.isMe);
  }

  @override
  bool operator ==(Object other) {
    return other is AuthorRecipesShownProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$authorRecipesShownHash() =>
    r'2b3da67577e46793a4e61ad68fd513b86d633d5f';

/// The recipes on the profile of the user with [authorId], the newest first.
/// The user's own profile ([isMe]) shows what their followers see.

final class AuthorRecipesShownFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<Recipe>>,
          (String, {bool isMe})
        > {
  AuthorRecipesShownFamily._()
    : super(
        retry: null,
        name: r'authorRecipesShownProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The recipes on the profile of the user with [authorId], the newest first.
  /// The user's own profile ([isMe]) shows what their followers see.

  AuthorRecipesShownProvider call(String authorId, {required bool isMe}) =>
      AuthorRecipesShownProvider._(
        argument: (authorId, isMe: isMe),
        from: this,
      );

  @override
  String toString() => r'authorRecipesShownProvider';
}
