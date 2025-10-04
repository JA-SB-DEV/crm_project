import 'package:freezed_annotation/freezed_annotation.dart';

part 'opportunity.freezed.dart';
part 'opportunity.g.dart';

// Definición de las etapas del embudo de ventas
enum OpportunityStage {
  @JsonValue('Calificacion')
  calificacion,
  @JsonValue('Propuesta')
  propuesta,
  @JsonValue('Negociacion')
  negociacion,
  @JsonValue('Cerrado Ganado')
  cerradoGanado,
  @JsonValue('Cerrado Perdido')
  cerradoPerdido,
}

@freezed
class Opportunity with _$Opportunity {
  const factory Opportunity({
    // ID de la tabla en Supabase (UUID)
    required String id,

    // Clave Foránea: ID del Contacto asociado (FK a contacts.id)
    @JsonKey(name: 'contact_id')
    required String contactId,
    
    // ID del usuario de Supabase al que pertenece esta oportunidad
    @JsonKey(name: 'user_id')
    required String userId,

    required String title,

    // El valor monetario, Supabase usa "numeric" que mapea a double/num en Dart.
    required double value,

    // Etapa actual de la oportunidad, crucial para la vista Kanban
    required OpportunityStage stage,

    @JsonKey(name: 'expected_close_date')
    required DateTime expectedCloseDate,

    // Fecha de creación del registro
    @JsonKey(name: 'created_at')
    required DateTime createdAt,
  }) = _Opportunity;

  // Constructor factory para crear una instancia desde un mapa JSON
  factory Opportunity.fromJson(Map<String, dynamic> json) => _$OpportunityFromJson(json);
}