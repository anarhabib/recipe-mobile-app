// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Joins this week's meals with their recipes, and remembers the picked
/// day. It starts on today.

@ProviderFor(DiaryController)
final diaryControllerProvider = DiaryControllerProvider._();

/// Joins this week's meals with their recipes, and remembers the picked
/// day. It starts on today.
final class DiaryControllerProvider
    extends $AsyncNotifierProvider<DiaryController, DiaryState> {
  /// Joins this week's meals with their recipes, and remembers the picked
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

String _$diaryControllerHash() => r'2d87cf9642651671cd23c104aedab7c8603e8e4a';

/// Joins this week's meals with their recipes, and remembers the picked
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
