// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_items.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user typed into the basket, newest first. Saved on the phone,
/// apart from the recipes' basket.

@ProviderFor(OwnItems)
final ownItemsProvider = OwnItemsProvider._();

/// What the user typed into the basket, newest first. Saved on the phone,
/// apart from the recipes' basket.
final class OwnItemsProvider
    extends $NotifierProvider<OwnItems, List<OwnItem>> {
  /// What the user typed into the basket, newest first. Saved on the phone,
  /// apart from the recipes' basket.
  OwnItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownItemsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownItemsHash();

  @$internal
  @override
  OwnItems create() => OwnItems();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<OwnItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<OwnItem>>(value),
    );
  }
}

String _$ownItemsHash() => r'509ff295f7420b506eb4822d59eccfa4dc081e51';

/// What the user typed into the basket, newest first. Saved on the phone,
/// apart from the recipes' basket.

abstract class _$OwnItems extends $Notifier<List<OwnItem>> {
  List<OwnItem> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<OwnItem>, List<OwnItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<OwnItem>, List<OwnItem>>,
              List<OwnItem>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
