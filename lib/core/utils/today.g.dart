// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's date at midnight. Screens read it here instead of calling
/// `DateTime.now()`, so tests can pick the day.
///
/// The app reads the clock again whenever it comes back to the front (see
/// `App`), so a new day is noticed.

@ProviderFor(today)
final todayProvider = TodayProvider._();

/// Today's date at midnight. Screens read it here instead of calling
/// `DateTime.now()`, so tests can pick the day.
///
/// The app reads the clock again whenever it comes back to the front (see
/// `App`), so a new day is noticed.

final class TodayProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// Today's date at midnight. Screens read it here instead of calling
  /// `DateTime.now()`, so tests can pick the day.
  ///
  /// The app reads the clock again whenever it comes back to the front (see
  /// `App`), so a new day is noticed.
  TodayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return today(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$todayHash() => r'358b0b7f403945fefb5a7179c76013f5ab918c6c';
