// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_goals_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's goals for a day. Saved on the phone.
///
/// It is in `data/`, not `presentation/`, so Recipe detail and Profile may
/// use it too.

@ProviderFor(DailyGoalsStore)
final dailyGoalsStoreProvider = DailyGoalsStoreProvider._();

/// The user's goals for a day. Saved on the phone.
///
/// It is in `data/`, not `presentation/`, so Recipe detail and Profile may
/// use it too.
final class DailyGoalsStoreProvider
    extends $NotifierProvider<DailyGoalsStore, DailyGoals> {
  /// The user's goals for a day. Saved on the phone.
  ///
  /// It is in `data/`, not `presentation/`, so Recipe detail and Profile may
  /// use it too.
  DailyGoalsStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dailyGoalsStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dailyGoalsStoreHash();

  @$internal
  @override
  DailyGoalsStore create() => DailyGoalsStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DailyGoals value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DailyGoals>(value),
    );
  }
}

String _$dailyGoalsStoreHash() => r'847ec94417d64310733408c8b287e518602360e7';

/// The user's goals for a day. Saved on the phone.
///
/// It is in `data/`, not `presentation/`, so Recipe detail and Profile may
/// use it too.

abstract class _$DailyGoalsStore extends $Notifier<DailyGoals> {
  DailyGoals build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DailyGoals, DailyGoals>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DailyGoals, DailyGoals>,
              DailyGoals,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
