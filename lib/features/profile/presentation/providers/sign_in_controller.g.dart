// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Checks what was typed on the sign-in page and sends it.
///
/// It doesn't say who is signed in: that comes from `accountStoreProvider`.

@ProviderFor(SignInController)
final signInControllerProvider = SignInControllerProvider._();

/// Checks what was typed on the sign-in page and sends it.
///
/// It doesn't say who is signed in: that comes from `accountStoreProvider`.
final class SignInControllerProvider
    extends $NotifierProvider<SignInController, SignInState> {
  /// Checks what was typed on the sign-in page and sends it.
  ///
  /// It doesn't say who is signed in: that comes from `accountStoreProvider`.
  SignInControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInControllerHash();

  @$internal
  @override
  SignInController create() => SignInController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignInState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignInState>(value),
    );
  }
}

String _$signInControllerHash() => r'd4eb623fba2130718315572da8751bdb6237304a';

/// Checks what was typed on the sign-in page and sends it.
///
/// It doesn't say who is signed in: that comes from `accountStoreProvider`.

abstract class _$SignInController extends $Notifier<SignInState> {
  SignInState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SignInState, SignInState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignInState, SignInState>,
              SignInState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
