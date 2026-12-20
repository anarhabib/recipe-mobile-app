// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_attempt.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Counts how often the photos were tried. Every photo on the screen watches
/// it: one that failed is loaded again, and the others stay as they are.
///
/// One clock serves all photos, so ten missing ones don't start ten timers.

@ProviderFor(PhotoAttempt)
final photoAttemptProvider = PhotoAttemptProvider._();

/// Counts how often the photos were tried. Every photo on the screen watches
/// it: one that failed is loaded again, and the others stay as they are.
///
/// One clock serves all photos, so ten missing ones don't start ten timers.
final class PhotoAttemptProvider extends $NotifierProvider<PhotoAttempt, int> {
  /// Counts how often the photos were tried. Every photo on the screen watches
  /// it: one that failed is loaded again, and the others stay as they are.
  ///
  /// One clock serves all photos, so ten missing ones don't start ten timers.
  PhotoAttemptProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoAttemptProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoAttemptHash();

  @$internal
  @override
  PhotoAttempt create() => PhotoAttempt();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$photoAttemptHash() => r'a28dbabee1b023fc6768c52775f44fdc6944e83d';

/// Counts how often the photos were tried. Every photo on the screen watches
/// it: one that failed is loaded again, and the others stay as they are.
///
/// One clock serves all photos, so ten missing ones don't start ten timers.

abstract class _$PhotoAttempt extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
