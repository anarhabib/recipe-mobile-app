// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shows the app's shopping list, and what to do with it.

@ProviderFor(BasketController)
final basketControllerProvider = BasketControllerProvider._();

/// Shows the app's shopping list, and what to do with it.
final class BasketControllerProvider
    extends $AsyncNotifierProvider<BasketController, BasketState> {
  /// Shows the app's shopping list, and what to do with it.
  BasketControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketControllerHash();

  @$internal
  @override
  BasketController create() => BasketController();
}

String _$basketControllerHash() => r'a09315f5fb4557a537e823da5a3d9ab2601c3983';

/// Shows the app's shopping list, and what to do with it.

abstract class _$BasketController extends $AsyncNotifier<BasketState> {
  FutureOr<BasketState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BasketState>, BasketState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BasketState>, BasketState>,
              AsyncValue<BasketState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
