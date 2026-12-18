// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cook_mode_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second.
///
/// It is dropped when the screen closes, which also stops the clock.

@ProviderFor(CookModeController)
final cookModeControllerProvider = CookModeControllerFamily._();

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second.
///
/// It is dropped when the screen closes, which also stops the clock.
final class CookModeControllerProvider
    extends $AsyncNotifierProvider<CookModeController, CookingSession> {
  /// Runs How to make for one recipe: moves between steps and counts the
  /// step's timer down every second.
  ///
  /// It is dropped when the screen closes, which also stops the clock.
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
    r'f7f4b1daa3ed982cbf6b15bb6e286a673232dc46';

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second.
///
/// It is dropped when the screen closes, which also stops the clock.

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
  /// step's timer down every second.
  ///
  /// It is dropped when the screen closes, which also stops the clock.

  CookModeControllerProvider call(String recipeId) =>
      CookModeControllerProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'cookModeControllerProvider';
}

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second.
///
/// It is dropped when the screen closes, which also stops the clock.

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
