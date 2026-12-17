// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kitchen_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KitchenDto _$KitchenDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_KitchenDto', json, ($checkedConvert) {
      final val = _KitchenDto(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
        ),
        shortName: $checkedConvert(
          'short_name',
          (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
        ),
        image: $checkedConvert('image', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'shortName': 'short_name'});

Map<String, dynamic> _$KitchenDtoToJson(_KitchenDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'short_name': instance.shortName,
      'image': instance.image,
    };
