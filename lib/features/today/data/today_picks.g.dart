// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_picks.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's dishes. They stay the same all day, unless one stops being safe
/// for the user or [another] is called. Empty when none of ours suits.

@ProviderFor(TodaysPicks)
final todaysPicksProvider = TodaysPicksProvider._();

/// Today's dishes. They stay the same all day, unless one stops being safe
/// for the user or [another] is called. Empty when none of ours suits.
final class TodaysPicksProvider
    extends $AsyncNotifierProvider<TodaysPicks, List<Recipe>> {
  /// Today's dishes. They stay the same all day, unless one stops being safe
  /// for the user or [another] is called. Empty when none of ours suits.
  TodaysPicksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todaysPicksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todaysPicksHash();

  @$internal
  @override
  TodaysPicks create() => TodaysPicks();
}

String _$todaysPicksHash() => r'5a94fc7811d9c7276854671e287c6093bcc1c474';

/// Today's dishes. They stay the same all day, unless one stops being safe
/// for the user or [another] is called. Empty when none of ours suits.

abstract class _$TodaysPicks extends $AsyncNotifier<List<Recipe>> {
  FutureOr<List<Recipe>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Recipe>>, List<Recipe>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Recipe>>, List<Recipe>>,
              AsyncValue<List<Recipe>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
