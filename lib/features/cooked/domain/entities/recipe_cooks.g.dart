// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_cooks.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeCooks _$RecipeCooksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RecipeCooks', json, ($checkedConvert) {
      final val = _RecipeCooks(
        count: $checkedConvert('count', (v) => (v as num?)?.toInt() ?? 0),
        posts: $checkedConvert(
          'posts',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => CookedPost.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <CookedPost>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$RecipeCooksToJson(_RecipeCooks instance) =>
    <String, dynamic>{'count': instance.count, 'posts': instance.posts};
