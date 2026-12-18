// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sold_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SoldDto _$SoldDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_SoldDto',
  json,
  ($checkedConvert) {
    final val = _SoldDto(
      way: $checkedConvert('as', (v) => v as String),
      kind: $checkedConvert('in', (v) => v as String? ?? 'pack'),
      sizes: $checkedConvert(
        'sizes',
        (v) =>
            (v as List<dynamic>?)?.map((e) => (e as num).toDouble()).toList() ??
            const <double>[],
      ),
      unit: $checkedConvert('unit', (v) => v as String? ?? 'g'),
      gramsPerUnit: $checkedConvert(
        'grams_per_unit',
        (v) => (v as num?)?.toDouble() ?? 1,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'way': 'as',
    'kind': 'in',
    'gramsPerUnit': 'grams_per_unit',
  },
);

Map<String, dynamic> _$SoldDtoToJson(_SoldDto instance) => <String, dynamic>{
  'as': instance.way,
  'in': instance.kind,
  'sizes': instance.sizes,
  'unit': instance.unit,
  'grams_per_unit': instance.gramsPerUnit,
};
