// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cooked_actions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cookedActions)
final cookedActionsProvider = CookedActionsProvider._();

final class CookedActionsProvider
    extends $FunctionalProvider<CookedActions, CookedActions, CookedActions>
    with $Provider<CookedActions> {
  CookedActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cookedActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cookedActionsHash();

  @$internal
  @override
  $ProviderElement<CookedActions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CookedActions create(Ref ref) {
    return cookedActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CookedActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CookedActions>(value),
    );
  }
}

String _$cookedActionsHash() => r'2a037b17fd7bd047e1b725b698ac263d126a2e93';
