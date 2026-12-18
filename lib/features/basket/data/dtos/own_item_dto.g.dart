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
      );
      return val;
    }, fieldKeyMap: const {'isBought': 'is_bought'});

Map<String, dynamic> _$OwnItemDtoToJson(_OwnItemDto instance) =>
    <String, dynamic>{'name': instance.name, 'is_bought': instance.isBought};
