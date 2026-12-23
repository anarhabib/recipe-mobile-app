// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_invite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FamilyInvite _$FamilyInviteFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_FamilyInvite',
      json,
      ($checkedConvert) {
        final val = _FamilyInvite(
          name: $checkedConvert('name', (v) => v as String),
          ownerHandle: $checkedConvert('owner_handle', (v) => v as String),
          memberCount: $checkedConvert(
            'member_count',
            (v) => (v as num).toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'ownerHandle': 'owner_handle',
        'memberCount': 'member_count',
      },
    );

Map<String, dynamic> _$FamilyInviteToJson(_FamilyInvite instance) =>
    <String, dynamic>{
      'name': instance.name,
      'owner_handle': instance.ownerHandle,
      'member_count': instance.memberCount,
    };
