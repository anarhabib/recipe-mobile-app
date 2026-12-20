// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_learned.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the user has swiped a row to the left once. Until then, the first
/// row of a list shows how (`SwipeToRemove`). Saved on the phone.

@ProviderFor(RemoveLearned)
final removeLearnedProvider = RemoveLearnedProvider._();

/// Whether the user has swiped a row to the left once. Until then, the first
/// row of a list shows how (`SwipeToRemove`). Saved on the phone.
final class RemoveLearnedProvider
    extends $NotifierProvider<RemoveLearned, bool> {
  /// Whether the user has swiped a row to the left once. Until then, the first
  /// row of a list shows how (`SwipeToRemove`). Saved on the phone.
  RemoveLearnedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'removeLearnedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$removeLearnedHash();

  @$internal
  @override
  RemoveLearned create() => RemoveLearned();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$removeLearnedHash() => r'197405fdce3011027b13d1cd198988e37eb374e9';

/// Whether the user has swiped a row to the left once. Until then, the first
/// row of a list shows how (`SwipeToRemove`). Saved on the phone.

abstract class _$RemoveLearned extends $Notifier<bool> {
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
