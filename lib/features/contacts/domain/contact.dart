import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact.freezed.dart';
part 'contact.g.dart';

// Definición de los estados del contacto (lo usaremos como un String en Supabase)
enum ContactStatus {
  @JsonValue('Lead')
  lead,
  @JsonValue('Prospecto')
  prospecto,
  @JsonValue('Cliente')
  cliente,
  @JsonValue('Inactivo')
  inactivo,
}

@freezed
class Contact with _$Contact {
  const factory Contact({
    // ID de la tabla en Supabase (UUID)
    required String id, 

    // ID del usuario de Supabase al que pertenece este contacto
    @JsonKey(name: 'user_id')
    required String userId,
    
    required String name,
    required String company,
    required String email,
    required String phone,

    // El estado del contacto, usando nuestro enum
    required ContactStatus status, 

    // Fecha de creación del registro
    @JsonKey(name: 'created_at')
    required DateTime createdAt,
  }) = _Contact;

  // Constructor factory para crear una instancia desde un mapa JSON (respuesta de Supabase)
  factory Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);
}