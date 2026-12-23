import 'package:freezed_annotation/freezed_annotation.dart';

part 'own_step.freezed.dart';

/// One step of an own recipe, as the user wrote it.
@freezed
abstract class OwnStep with _$OwnStep {
  const factory({
    required String text,

    /// How long the step's timer runs, or null for a step without one.
    int? timerMinutes,
  }) = _OwnStep;
}
