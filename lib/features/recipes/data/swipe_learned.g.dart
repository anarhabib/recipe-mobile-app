// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'swipe_learned.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the user has swiped recipe cards often enough. Until then, the card
/// nudges to show that it can be swiped. Saved on the phone.

@ProviderFor(SwipeLearned)
final swipeLearnedProvider = SwipeLearnedProvider._();

/// Whether the user has swiped recipe cards often enough. Until then, the card
/// nudges to show that it can be swiped. Saved on the phone.
final class SwipeLearnedProvider extends $NotifierProvider<SwipeLearned, bool> {
  /// Whether the user has swiped recipe cards often enough. Until then, the card
  /// nudges to show that it can be swiped. Saved on the phone.
  SwipeLearnedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'swipeLearnedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$swipeLearnedHash();

  @$internal
  @override
  SwipeLearned create() => SwipeLearned();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$swipeLearnedHash() => r'1b82cfb2bd087c88d9d16a9d25101443aedbbf70';

/// Whether the user has swiped recipe cards often enough. Until then, the card
/// nudges to show that it can be swiped. Saved on the phone.

abstract class _$SwipeLearned extends $Notifier<bool> {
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
