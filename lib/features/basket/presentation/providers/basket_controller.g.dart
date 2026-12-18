// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Turns the app's basket into a shopping list for the screen.

@ProviderFor(BasketController)
final basketControllerProvider = BasketControllerProvider._();

/// Turns the app's basket into a shopping list for the screen.
final class BasketControllerProvider
    extends $AsyncNotifierProvider<BasketController, BasketState> {
  /// Turns the app's basket into a shopping list for the screen.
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

String _$basketControllerHash() => r'02e021d0d52e4eb0c770fc5e8e11e422f58d312f';

/// Turns the app's basket into a shopping list for the screen.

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
