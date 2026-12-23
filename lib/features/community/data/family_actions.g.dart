// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_actions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(familyActions)
final familyActionsProvider = FamilyActionsProvider._();

final class FamilyActionsProvider
    extends $FunctionalProvider<FamilyActions, FamilyActions, FamilyActions>
    with $Provider<FamilyActions> {
  FamilyActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'familyActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$familyActionsHash();

  @$internal
  @override
  $ProviderElement<FamilyActions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FamilyActions create(Ref ref) {
    return familyActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FamilyActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FamilyActions>(value),
    );
  }
}

String _$familyActionsHash() => r'7f3a22713589039c22159aa448a3629c285bbb23';
