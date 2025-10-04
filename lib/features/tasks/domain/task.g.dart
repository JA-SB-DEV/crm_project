// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskImpl _$$TaskImplFromJson(Map<String, dynamic> json) => _$TaskImpl(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  contactId: json['contact_id'] as String?,
  opportunityId: json['opportunity_id'] as String?,
  description: json['description'] as String,
  type: $enumDecode(_$TaskTypeEnumMap, json['type']),
  dueDate: DateTime.parse(json['due_date'] as String),
  isCompleted: json['is_completed'] as bool,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$TaskImplToJson(_$TaskImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'contact_id': instance.contactId,
      'opportunity_id': instance.opportunityId,
      'description': instance.description,
      'type': _$TaskTypeEnumMap[instance.type]!,
      'due_date': instance.dueDate.toIso8601String(),
      'is_completed': instance.isCompleted,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$TaskTypeEnumMap = {
  TaskType.llamada: 'Llamada',
  TaskType.email: 'Email',
  TaskType.reunion: 'Reunion',
  TaskType.nota: 'Nota',
};
