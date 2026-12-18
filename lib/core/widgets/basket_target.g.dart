// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_target.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Marks the basket icon in the nav, so `FlyToTarget` knows where a dot
/// added to the basket should land.
///
/// It lives in `core/` because the nav (in `app/`) attaches it and screens
/// in `features/` read it, and features never import `app/router`.

@ProviderFor(basketTarget)
final basketTargetProvider = BasketTargetProvider._();

/// Marks the basket icon in the nav, so `FlyToTarget` knows where a dot
/// added to the basket should land.
///
/// It lives in `core/` because the nav (in `app/`) attaches it and screens
/// in `features/` read it, and features never import `app/router`.

final class BasketTargetProvider
    extends
        $FunctionalProvider<
          GlobalKey<State<StatefulWidget>>,
          GlobalKey<State<StatefulWidget>>,
          GlobalKey<State<StatefulWidget>>
        >
    with $Provider<GlobalKey<State<StatefulWidget>>> {
  /// Marks the basket icon in the nav, so `FlyToTarget` knows where a dot
  /// added to the basket should land.
  ///
  /// It lives in `core/` because the nav (in `app/`) attaches it and screens
  /// in `features/` read it, and features never import `app/router`.
  BasketTargetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketTargetProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketTargetHash();

  @$internal
  @override
  $ProviderElement<GlobalKey<State<StatefulWidget>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GlobalKey<State<StatefulWidget>> create(Ref ref) {
    return basketTarget(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GlobalKey<State<StatefulWidget>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GlobalKey<State<StatefulWidget>>>(
        value,
      ),
    );
  }
}

String _$basketTargetHash() => r'bfebd102be48824cf7186ea8a279af87c0bde57d';
