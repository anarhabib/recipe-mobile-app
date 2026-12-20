// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cook_mode_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second. It rings when the time is up, shows the
/// timer on the lock screen, and keeps the phone's screen on.
///
/// It is dropped when the screen closes, which stops all of that.

@ProviderFor(CookModeController)
final cookModeControllerProvider = CookModeControllerFamily._();

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second. It rings when the time is up, shows the
/// timer on the lock screen, and keeps the phone's screen on.
///
/// It is dropped when the screen closes, which stops all of that.
final class CookModeControllerProvider
    extends $AsyncNotifierProvider<CookModeController, CookingSession> {
  /// Runs How to make for one recipe: moves between steps and counts the
  /// step's timer down every second. It rings when the time is up, shows the
  /// timer on the lock screen, and keeps the phone's screen on.
  ///
  /// It is dropped when the screen closes, which stops all of that.
  CookModeControllerProvider._({
    required CookModeControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cookModeControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cookModeControllerHash();

  @override
  String toString() {
    return r'cookModeControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CookModeController create() => CookModeController();

  @override
  bool operator ==(Object other) {
    return other is CookModeControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cookModeControllerHash() =>
    r'26b44a34a79e73b54f98f75692d907370c7f7fa1';

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second. It rings when the time is up, shows the
/// timer on the lock screen, and keeps the phone's screen on.
///
/// It is dropped when the screen closes, which stops all of that.

final class CookModeControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CookModeController,
          AsyncValue<CookingSession>,
          CookingSession,
          FutureOr<CookingSession>,
          String
        > {
  CookModeControllerFamily._()
    : super(
        retry: null,
        name: r'cookModeControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Runs How to make for one recipe: moves between steps and counts the
  /// step's timer down every second. It rings when the time is up, shows the
  /// timer on the lock screen, and keeps the phone's screen on.
  ///
  /// It is dropped when the screen closes, which stops all of that.

  CookModeControllerProvider call(String recipeId) =>
      CookModeControllerProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'cookModeControllerProvider';
}

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second. It rings when the time is up, shows the
/// timer on the lock screen, and keeps the phone's screen on.
///
/// It is dropped when the screen closes, which stops all of that.

abstract class _$CookModeController extends $AsyncNotifier<CookingSession> {
  late final _$args = ref.$arg as String;
  String get recipeId => _$args;

  FutureOr<CookingSession> build(String recipeId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CookingSession>, CookingSession>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CookingSession>, CookingSession>,
              AsyncValue<CookingSession>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
