// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_left.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What is left of today's goals after the meals in the diary. With
/// standard goals too: they follow the calories, like on the Diary's rings.

@ProviderFor(todayLeft)
final todayLeftProvider = TodayLeftProvider._();

/// What is left of today's goals after the meals in the diary. With
/// standard goals too: they follow the calories, like on the Diary's rings.

final class TodayLeftProvider
    extends
        $FunctionalProvider<
          AsyncValue<Nutrition>,
          Nutrition,
          FutureOr<Nutrition>
        >
    with $FutureModifier<Nutrition>, $FutureProvider<Nutrition> {
  /// What is left of today's goals after the meals in the diary. With
  /// standard goals too: they follow the calories, like on the Diary's rings.
  TodayLeftProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayLeftProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayLeftHash();

  @$internal
  @override
  $FutureProviderElement<Nutrition> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Nutrition> create(Ref ref) {
    return todayLeft(ref);
  }
}

String _$todayLeftHash() => r'0bb4f942a2374e31a90b680127106d35a2365b9e';
