// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the kitchens and recipes for Discover and remembers which kitchen
/// is picked.

@ProviderFor(DiscoverController)
final discoverControllerProvider = DiscoverControllerProvider._();

/// Loads the kitchens and recipes for Discover and remembers which kitchen
/// is picked.
final class DiscoverControllerProvider
    extends $AsyncNotifierProvider<DiscoverController, DiscoverState> {
  /// Loads the kitchens and recipes for Discover and remembers which kitchen
  /// is picked.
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
    r'e406bc2f174c550da39f0e98f1bb568bfcaa8493';

/// Loads the kitchens and recipes for Discover and remembers which kitchen
/// is picked.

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
