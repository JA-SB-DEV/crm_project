// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opportunity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OpportunityImpl _$$OpportunityImplFromJson(Map<String, dynamic> json) =>
    _$OpportunityImpl(
      id: json['id'] as String,
      contactId: json['contact_id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      value: (json['value'] as num).toDouble(),
      stage: $enumDecode(_$OpportunityStageEnumMap, json['stage']),
      expectedCloseDate: DateTime.parse(json['expected_close_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$OpportunityImplToJson(_$OpportunityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contact_id': instance.contactId,
      'user_id': instance.userId,
      'title': instance.title,
      'value': instance.value,
      'stage': _$OpportunityStageEnumMap[instance.stage]!,
      'expected_close_date': instance.expectedCloseDate.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$OpportunityStageEnumMap = {
  OpportunityStage.calificacion: 'Calificacion',
  OpportunityStage.propuesta: 'Propuesta',
  OpportunityStage.negociacion: 'Negociacion',
  OpportunityStage.cerradoGanado: 'Cerrado Ganado',
  OpportunityStage.cerradoPerdido: 'Cerrado Perdido',
};
