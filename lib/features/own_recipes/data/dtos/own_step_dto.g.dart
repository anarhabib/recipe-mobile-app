// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_step_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OwnStepDto _$OwnStepDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_OwnStepDto', json, ($checkedConvert) {
      final val = _OwnStepDto(
        text: $checkedConvert('text', (v) => v as String),
        timerMinutes: $checkedConvert(
          'timer_minutes',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'timerMinutes': 'timer_minutes'});

Map<String, dynamic> _$OwnStepDtoToJson(_OwnStepDto instance) =>
    <String, dynamic>{
      'text': instance.text,
      'timer_minutes': instance.timerMinutes,
    };
