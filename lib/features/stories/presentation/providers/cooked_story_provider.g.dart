// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cooked_story_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The "Bişirdim" card of the recipe just cooked, dated today.

@ProviderFor(cookedStory)
final cookedStoryProvider = CookedStoryFamily._();

/// The "Bişirdim" card of the recipe just cooked, dated today.

final class CookedStoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<CookedStory>,
          CookedStory,
          FutureOr<CookedStory>
        >
    with $FutureModifier<CookedStory>, $FutureProvider<CookedStory> {
  /// The "Bişirdim" card of the recipe just cooked, dated today.
  CookedStoryProvider._({
    required CookedStoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cookedStoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cookedStoryHash();

  @override
  String toString() {
    return r'cookedStoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CookedStory> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CookedStory> create(Ref ref) {
    final argument = this.argument as String;
    return cookedStory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CookedStoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cookedStoryHash() => r'c178f6b15611abbcfee1c6e4870dc7c2ded6086e';

/// The "Bişirdim" card of the recipe just cooked, dated today.

final class CookedStoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CookedStory>, String> {
  CookedStoryFamily._()
    : super(
        retry: null,
        name: r'cookedStoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The "Bişirdim" card of the recipe just cooked, dated today.

  CookedStoryProvider call(String recipeId) =>
      CookedStoryProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'cookedStoryProvider';
}
