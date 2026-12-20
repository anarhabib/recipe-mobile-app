// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_to_buy.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the coming plan would add to the basket, minus what is at home and
/// what is already there. Empty until the basket and recipes are loaded.

@ProviderFor(planToBuy)
final planToBuyProvider = PlanToBuyProvider._();

/// What the coming plan would add to the basket, minus what is at home and
/// what is already there. Empty until the basket and recipes are loaded.

final class PlanToBuyProvider
    extends
        $FunctionalProvider<
          List<BasketEntry>,
          List<BasketEntry>,
          List<BasketEntry>
        >
    with $Provider<List<BasketEntry>> {
  /// What the coming plan would add to the basket, minus what is at home and
  /// what is already there. Empty until the basket and recipes are loaded.
  PlanToBuyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planToBuyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planToBuyHash();

  @$internal
  @override
  $ProviderElement<List<BasketEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<BasketEntry> create(Ref ref) {
    return planToBuy(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<BasketEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<BasketEntry>>(value),
    );
  }
}

String _$planToBuyHash() => r'c8aecd58816c8711d6a12389f813badc99a3192c';
