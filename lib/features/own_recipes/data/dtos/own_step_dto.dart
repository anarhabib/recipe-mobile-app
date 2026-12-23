import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/own_recipes/domain/entities/own_step.dart';

part 'own_step_dto.freezed.dart';
part 'own_step_dto.g.dart';

/// One step of an own recipe as JSON stores it.
@freezed
abstract class OwnStepDto with _$OwnStepDto {
  const factory({required String text, int? timerMinutes}) = _OwnStepDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnStepDtoFromJson(json);

  factory fromEntity(OwnStep step) {
    return OwnStepDto(text: step.text, timerMinutes: step.timerMinutes);
  }

  OwnStep toEntity() => OwnStep(text: text, timerMinutes: timerMinutes);
}
