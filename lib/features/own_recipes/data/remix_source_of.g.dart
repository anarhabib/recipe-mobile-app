// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remix_source_of.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the recipe with [recipeId] was made from, or null when it isn't a
/// remix.

@ProviderFor(remixSourceOf)
final remixSourceOfProvider = RemixSourceOfFamily._();

/// What the recipe with [recipeId] was made from, or null when it isn't a
/// remix.

final class RemixSourceOfProvider
    extends $FunctionalProvider<RemixSource?, RemixSource?, RemixSource?>
    with $Provider<RemixSource?> {
  /// What the recipe with [recipeId] was made from, or null when it isn't a
  /// remix.
  RemixSourceOfProvider._({
    required RemixSourceOfFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'remixSourceOfProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$remixSourceOfHash();

  @override
  String toString() {
    return r'remixSourceOfProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<RemixSource?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RemixSource? create(Ref ref) {
    final argument = this.argument as String;
    return remixSourceOf(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RemixSource? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RemixSource?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RemixSourceOfProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$remixSourceOfHash() => r'6a7c8b416b0e75202198a45a36075ad761623a21';

/// What the recipe with [recipeId] was made from, or null when it isn't a
/// remix.

final class RemixSourceOfFamily extends $Family
    with $FunctionalFamilyOverride<RemixSource?, String> {
  RemixSourceOfFamily._()
    : super(
        retry: null,
        name: r'remixSourceOfProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the recipe with [recipeId] was made from, or null when it isn't a
  /// remix.

  RemixSourceOfProvider call(String recipeId) =>
      RemixSourceOfProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'remixSourceOfProvider';
}
