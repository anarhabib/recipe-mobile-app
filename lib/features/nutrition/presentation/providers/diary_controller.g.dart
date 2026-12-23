// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Joins one week's meals and planned meals with their recipes and own
/// meals, and remembers the picked week and day. It starts on today.

@ProviderFor(DiaryController)
final diaryControllerProvider = DiaryControllerProvider._();

/// Joins one week's meals and planned meals with their recipes and own
/// meals, and remembers the picked week and day. It starts on today.
final class DiaryControllerProvider
    extends $AsyncNotifierProvider<DiaryController, DiaryState> {
  /// Joins one week's meals and planned meals with their recipes and own
  /// meals, and remembers the picked week and day. It starts on today.
  DiaryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'diaryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$diaryControllerHash();

  @$internal
  @override
  DiaryController create() => DiaryController();
}

String _$diaryControllerHash() => r'f2246261146b6b34bbac1369561aeb9658b17204';

/// Joins one week's meals and planned meals with their recipes and own
/// meals, and remembers the picked week and day. It starts on today.

abstract class _$DiaryController extends $AsyncNotifier<DiaryState> {
  FutureOr<DiaryState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DiaryState>, DiaryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DiaryState>, DiaryState>,
              AsyncValue<DiaryState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
