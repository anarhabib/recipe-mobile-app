// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_cooks_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Who cooked the recipe with [recipeId]. Null while the community is off.
/// Throws the failure when the server can't be reached.

@ProviderFor(recipeCooks)
final recipeCooksProvider = RecipeCooksFamily._();

/// Who cooked the recipe with [recipeId]. Null while the community is off.
/// Throws the failure when the server can't be reached.

final class RecipeCooksProvider
    extends
        $FunctionalProvider<
          AsyncValue<RecipeCooks?>,
          RecipeCooks?,
          FutureOr<RecipeCooks?>
        >
    with $FutureModifier<RecipeCooks?>, $FutureProvider<RecipeCooks?> {
  /// Who cooked the recipe with [recipeId]. Null while the community is off.
  /// Throws the failure when the server can't be reached.
  RecipeCooksProvider._({
    required RecipeCooksFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recipeCooksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recipeCooksHash();

  @override
  String toString() {
    return r'recipeCooksProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RecipeCooks?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RecipeCooks?> create(Ref ref) {
    final argument = this.argument as String;
    return recipeCooks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeCooksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeCooksHash() => r'bf12a5fffa2af6caa53f1938c2f8efddfb1cbc9b';

/// Who cooked the recipe with [recipeId]. Null while the community is off.
/// Throws the failure when the server can't be reached.

final class RecipeCooksFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RecipeCooks?>, String> {
  RecipeCooksFamily._()
    : super(
        retry: null,
        name: r'recipeCooksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Who cooked the recipe with [recipeId]. Null while the community is off.
  /// Throws the failure when the server can't be reached.

  RecipeCooksProvider call(String recipeId) =>
      RecipeCooksProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'recipeCooksProvider';
}

/// Whether the user can add a photo to the recipe with [recipeId]: it isn't
/// their own, and its author still shares it.

@ProviderFor(canShareCooked)
final canShareCookedProvider = CanShareCookedFamily._();

/// Whether the user can add a photo to the recipe with [recipeId]: it isn't
/// their own, and its author still shares it.

final class CanShareCookedProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the user can add a photo to the recipe with [recipeId]: it isn't
  /// their own, and its author still shares it.
  CanShareCookedProvider._({
    required CanShareCookedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'canShareCookedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$canShareCookedHash();

  @override
  String toString() {
    return r'canShareCookedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return canShareCooked(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CanShareCookedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$canShareCookedHash() => r'48131562886e41236d72a4400bcc37d38b082816';

/// Whether the user can add a photo to the recipe with [recipeId]: it isn't
/// their own, and its author still shares it.

final class CanShareCookedFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  CanShareCookedFamily._()
    : super(
        retry: null,
        name: r'canShareCookedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether the user can add a photo to the recipe with [recipeId]: it isn't
  /// their own, and its author still shares it.

  CanShareCookedProvider call(String recipeId) =>
      CanShareCookedProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'canShareCookedProvider';
}

/// How often others cooked the recipes of the user with [userId]. Null
/// without an answer.

@ProviderFor(cookedTotal)
final cookedTotalProvider = CookedTotalFamily._();

/// How often others cooked the recipes of the user with [userId]. Null
/// without an answer.

final class CookedTotalProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, FutureOr<int?>>
    with $FutureModifier<int?>, $FutureProvider<int?> {
  /// How often others cooked the recipes of the user with [userId]. Null
  /// without an answer.
  CookedTotalProvider._({
    required CookedTotalFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cookedTotalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cookedTotalHash();

  @override
  String toString() {
    return r'cookedTotalProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int?> create(Ref ref) {
    final argument = this.argument as String;
    return cookedTotal(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CookedTotalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cookedTotalHash() => r'53b7fcd675299d5297f8f1775ef1627d52630403';

/// How often others cooked the recipes of the user with [userId]. Null
/// without an answer.

final class CookedTotalFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int?>, String> {
  CookedTotalFamily._()
    : super(
        retry: null,
        name: r'cookedTotalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// How often others cooked the recipes of the user with [userId]. Null
  /// without an answer.

  CookedTotalProvider call(String userId) =>
      CookedTotalProvider._(argument: userId, from: this);

  @override
  String toString() => r'cookedTotalProvider';
}

/// How many dishes the user with [userId] cooked and shared. Null without an
/// answer.

@ProviderFor(cookedBy)
final cookedByProvider = CookedByFamily._();

/// How many dishes the user with [userId] cooked and shared. Null without an
/// answer.

final class CookedByProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, FutureOr<int?>>
    with $FutureModifier<int?>, $FutureProvider<int?> {
  /// How many dishes the user with [userId] cooked and shared. Null without an
  /// answer.
  CookedByProvider._({
    required CookedByFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cookedByProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cookedByHash();

  @override
  String toString() {
    return r'cookedByProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int?> create(Ref ref) {
    final argument = this.argument as String;
    return cookedBy(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CookedByProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cookedByHash() => r'7526bbc52dc2099ae7fe77b47d5069fa4b8514a5';

/// How many dishes the user with [userId] cooked and shared. Null without an
/// answer.

final class CookedByFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int?>, String> {
  CookedByFamily._()
    : super(
        retry: null,
        name: r'cookedByProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// How many dishes the user with [userId] cooked and shared. Null without an
  /// answer.

  CookedByProvider call(String userId) =>
      CookedByProvider._(argument: userId, from: this);

  @override
  String toString() => r'cookedByProvider';
}

@ProviderFor(_communityIsOn)
final _communityIsOnProvider = _CommunityIsOnProvider._();

final class _CommunityIsOnProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  _CommunityIsOnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_communityIsOnProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_communityIsOnHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return _communityIsOn(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$_communityIsOnHash() => r'f2bf5ca4028516ba2b223015075e2ae236775ad9';
