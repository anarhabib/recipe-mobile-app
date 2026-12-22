// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_story_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The "Bugünkü nəticə" card of one day of the diary.

@ProviderFor(dayStory)
final dayStoryProvider = DayStoryFamily._();

/// The "Bugünkü nəticə" card of one day of the diary.

final class DayStoryProvider
    extends
        $FunctionalProvider<AsyncValue<DayStory>, DayStory, FutureOr<DayStory>>
    with $FutureModifier<DayStory>, $FutureProvider<DayStory> {
  /// The "Bugünkü nəticə" card of one day of the diary.
  DayStoryProvider._({
    required DayStoryFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'dayStoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dayStoryHash();

  @override
  String toString() {
    return r'dayStoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DayStory> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<DayStory> create(Ref ref) {
    final argument = this.argument as DateTime;
    return dayStory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DayStoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dayStoryHash() => r'19c6d511d81cfa1d4cf09f0f9da3b67180ee538e';

/// The "Bugünkü nəticə" card of one day of the diary.

final class DayStoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DayStory>, DateTime> {
  DayStoryFamily._()
    : super(
        retry: null,
        name: r'dayStoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The "Bugünkü nəticə" card of one day of the diary.

  DayStoryProvider call(DateTime day) =>
      DayStoryProvider._(argument: day, from: this);

  @override
  String toString() => r'dayStoryProvider';
}
