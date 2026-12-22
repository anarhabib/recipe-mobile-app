// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the kitchens and recipes for Discover and remembers the picked
/// meal category and kitchen.

@ProviderFor(DiscoverController)
final discoverControllerProvider = DiscoverControllerProvider._();

/// Loads the kitchens and recipes for Discover and remembers the picked
/// meal category and kitchen.
final class DiscoverControllerProvider
    extends $AsyncNotifierProvider<DiscoverController, DiscoverState> {
  /// Loads the kitchens and recipes for Discover and remembers the picked
  /// meal category and kitchen.
  DiscoverControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'discoverControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$discoverControllerHash();

  @$internal
  @override
  DiscoverController create() => DiscoverController();
}

String _$discoverControllerHash() =>
    r'1376755ed56c042129b88c991284e974b14f43b3';

/// Loads the kitchens and recipes for Discover and remembers the picked
/// meal category and kitchen.

abstract class _$DiscoverController extends $AsyncNotifier<DiscoverState> {
  FutureOr<DiscoverState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DiscoverState>, DiscoverState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DiscoverState>, DiscoverState>,
              AsyncValue<DiscoverState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
