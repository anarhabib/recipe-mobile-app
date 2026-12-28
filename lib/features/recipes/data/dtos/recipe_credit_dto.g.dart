// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_credit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeCreditDto _$RecipeCreditDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_RecipeCreditDto', json, ($checkedConvert) {
  final val = _RecipeCreditDto(
    title: $checkedConvert('title', (v) => v as String),
    sourceUrl: $checkedConvert('source_url', (v) => v as String),
    author: $checkedConvert('author', (v) => v as String),
    license: $checkedConvert('license', (v) => v as String),
    licenseUrl: $checkedConvert('license_url', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'sourceUrl': 'source_url', 'licenseUrl': 'license_url'});

Map<String, dynamic> _$RecipeCreditDtoToJson(_RecipeCreditDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'source_url': instance.sourceUrl,
      'author': instance.author,
      'license': instance.license,
      'license_url': instance.licenseUrl,
    };
