import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

// Definición de los tipos de actividades
enum TaskType {
  @JsonValue('Llamada')
  llamada,
  @JsonValue('Email')
  email,
  @JsonValue('Reunion')
  reunion,
  @JsonValue('Nota')
  nota,
}

@freezed
class Task with _$Task {
  const factory Task({
    required String id,

    // ID del usuario de Supabase al que pertenece esta tarea
    @JsonKey(name: 'user_id')
    required String userId,

    // FK Opcional: ID del Contacto (puede ser null)
    @JsonKey(name: 'contact_id')
    String? contactId, 

    // FK Opcional: ID de la Oportunidad (puede ser null)
    @JsonKey(name: 'opportunity_id')
    String? opportunityId, 

    required String description,
    required TaskType type,

    @JsonKey(name: 'due_date')
    required DateTime dueDate,

    @JsonKey(name: 'is_completed')
    required bool isCompleted,

    @JsonKey(name: 'created_at')
    required DateTime createdAt,
  }) = _Task;

  // Constructor factory para crear una instancia desde un mapa JSON
  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}