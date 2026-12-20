// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_day.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The coming day the user was planning in the Diary when they went to
/// Discover for a dish. The recipe's plan sheet starts on it. Null when
/// nobody is planning; it is not saved.

@ProviderFor(PlanDay)
final planDayProvider = PlanDayProvider._();

/// The coming day the user was planning in the Diary when they went to
/// Discover for a dish. The recipe's plan sheet starts on it. Null when
/// nobody is planning; it is not saved.
final class PlanDayProvider extends $NotifierProvider<PlanDay, DateTime?> {
  /// The coming day the user was planning in the Diary when they went to
  /// Discover for a dish. The recipe's plan sheet starts on it. Null when
  /// nobody is planning; it is not saved.
  PlanDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planDayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planDayHash();

  @$internal
  @override
  PlanDay create() => PlanDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }
}

String _$planDayHash() => r'738d8c318dd0627381bcc591e359b8d0b31e9325';

/// The coming day the user was planning in the Diary when they went to
/// Discover for a dish. The recipe's plan sheet starts on it. Null when
/// nobody is planning; it is not saved.

abstract class _$PlanDay extends $Notifier<DateTime?> {
  DateTime? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime?, DateTime?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime?, DateTime?>,
              DateTime?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
