// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OwnItemDto _$OwnItemDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_OwnItemDto', json, ($checkedConvert) {
      final val = _OwnItemDto(
        name: $checkedConvert('name', (v) => v as String),
        isBought: $checkedConvert('is_bought', (v) => v as bool),
        amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble()),
        unit: $checkedConvert(
          'unit',
          (v) => $enumDecodeNullable(_$OwnUnitEnumMap, v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'isBought': 'is_bought'});

Map<String, dynamic> _$OwnItemDtoToJson(_OwnItemDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'is_bought': instance.isBought,
      'amount': instance.amount,
      'unit': _$OwnUnitEnumMap[instance.unit],
    };

const _$OwnUnitEnumMap = {
  OwnUnit.piece: 'piece',
  OwnUnit.pack: 'pack',
  OwnUnit.gram: 'gram',
  OwnUnit.kilogram: 'kilogram',
  OwnUnit.millilitre: 'millilitre',
  OwnUnit.litre: 'litre',
};
