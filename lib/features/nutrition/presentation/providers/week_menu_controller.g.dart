// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_menu_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Makes the week menu, changes it, and writes it into the plan.
///
/// It reads the goals, choices and plan once instead of watching them:
/// the menu must not change by itself while the user looks at it.

@ProviderFor(WeekMenuController)
final weekMenuControllerProvider = WeekMenuControllerProvider._();

/// Makes the week menu, changes it, and writes it into the plan.
///
/// It reads the goals, choices and plan once instead of watching them:
/// the menu must not change by itself while the user looks at it.
final class WeekMenuControllerProvider
    extends $AsyncNotifierProvider<WeekMenuController, WeekMenuState> {
  /// Makes the week menu, changes it, and writes it into the plan.
  ///
  /// It reads the goals, choices and plan once instead of watching them:
  /// the menu must not change by itself while the user looks at it.
  WeekMenuControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weekMenuControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weekMenuControllerHash();

  @$internal
  @override
  WeekMenuController create() => WeekMenuController();
}

String _$weekMenuControllerHash() =>
    r'afeacf3152e0aa737a41d527787644d9e457eae3';

/// Makes the week menu, changes it, and writes it into the plan.
///
/// It reads the goals, choices and plan once instead of watching them:
/// the menu must not change by itself while the user looks at it.

abstract class _$WeekMenuController extends $AsyncNotifier<WeekMenuState> {
  FutureOr<WeekMenuState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<WeekMenuState>, WeekMenuState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<WeekMenuState>, WeekMenuState>,
              AsyncValue<WeekMenuState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
