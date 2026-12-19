// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exact_alarm_asked.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the app has asked for exact timer alarms. It asks only once.

@ProviderFor(ExactAlarmAsked)
final exactAlarmAskedProvider = ExactAlarmAskedProvider._();

/// Whether the app has asked for exact timer alarms. It asks only once.
final class ExactAlarmAskedProvider
    extends $NotifierProvider<ExactAlarmAsked, bool> {
  /// Whether the app has asked for exact timer alarms. It asks only once.
  ExactAlarmAskedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exactAlarmAskedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exactAlarmAskedHash();

  @$internal
  @override
  ExactAlarmAsked create() => ExactAlarmAsked();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$exactAlarmAskedHash() => r'ebaf344f8232e0186a47eda653d27d8254f6b835';

/// Whether the app has asked for exact timer alarms. It asks only once.

abstract class _$ExactAlarmAsked extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
