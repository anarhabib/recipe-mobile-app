// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads this week's meals with their recipes, and remembers the picked
/// day. It starts on today.

@ProviderFor(DiaryController)
final diaryControllerProvider = DiaryControllerProvider._();

/// Loads this week's meals with their recipes, and remembers the picked
/// day. It starts on today.
final class DiaryControllerProvider
    extends $AsyncNotifierProvider<DiaryController, DiaryState> {
  /// Loads this week's meals with their recipes, and remembers the picked
  /// day. It starts on today.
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

String _$diaryControllerHash() => r'eacb704d7b41e32a43e508c07b355f22a3ae892e';

/// Loads this week's meals with their recipes, and remembers the picked
/// day. It starts on today.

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
