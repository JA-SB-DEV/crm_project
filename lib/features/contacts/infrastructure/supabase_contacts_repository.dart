import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:crm_project/features/contacts/infrastructure/contacts_repository.dart';
import 'package:crm_project/features/contacts/domain/contact.dart';

// El nombre de la tabla en Supabase
const String kContactsTable = 'contacts';

class SupabaseContactsRepository implements ContactsRepository {
  final SupabaseClient _supabaseClient;

  SupabaseContactsRepository(this._supabaseClient);

  // --- 1. CREAR ---
  @override
  Future<Contact> createContact(Contact contact) async {
    try {
      // 1. Convierte el modelo Contact a JSON. Usamos toJson() generado por Freezed.
      final json = contact.toJson();
      
      // 2. Ejecuta la inserción en Supabase y pide que devuelva el objeto insertado (*).
      final response = await _supabaseClient
          .from(kContactsTable)
          .insert(json)
          .select()
          .single();

      // 3. Convierte la respuesta JSON de Supabase de vuelta al modelo Contact.
      return Contact.fromJson(response);
    } catch (e) {
      throw Exception('Error al crear contacto en Supabase: $e');
    }
  }

  // --- 2. LEER/OBSERVAR (Tiempo Real) ---
  @override
  Stream<List<Contact>> watchAllContacts(String userId) {
    // 1. Supabase nos permite "suscribirnos" a cambios en la tabla.
    return _supabaseClient
        .from(kContactsTable)
        .stream(primaryKey: ['id']) // Observa los cambios por ID
        .eq('user_id', userId) // Filtra solo los contactos del usuario logueado
        // Importante: No usar orderBy() aquí, ya que requiere índices en Supabase.
        // Ordenaremos la lista en la capa de Providers (Riverpod).
        .map((listOfJsons) {
          // Mapea la lista de JSONs a una lista de modelos Contact
          return listOfJsons.map((json) => Contact.fromJson(json)).toList();
        });
  }

  // --- 3. OBTENER POR ID ---
  @override
  Future<Contact?> getContactById(String contactId) async {
    try {
      final response = await _supabaseClient
          .from(kContactsTable)
          .select()
          .eq('id', contactId)
          .maybeSingle(); // Usamos maybeSingle para manejar el caso de no encontrado

      if (response == null) return null;
      return Contact.fromJson(response);
    } catch (e) {
      throw Exception('Error al obtener contacto por ID: $e');
    }
  }

  // --- 4. ACTUALIZAR ---
  @override
  Future<void> updateContact(Contact contact) async {
    try {
      // 1. Convierte el modelo a JSON.
      final json = contact.toJson();
      // 2. Ejecuta el update: Solo actualiza los campos, donde el ID coincide.
      await _supabaseClient
          .from(kContactsTable)
          .update(json)
          .eq('id', contact.id);
    } catch (e) {
      throw Exception('Error al actualizar contacto en Supabase: $e');
    }
  }

  // --- 5. ELIMINAR ---
  @override
  Future<void> deleteContact(String contactId) async {
    try {
      // Ejecuta el delete donde el ID coincide
      await _supabaseClient
          .from(kContactsTable)
          .delete()
          .eq('id', contactId);
    } catch (e) {
      throw Exception('Error al eliminar contacto en Supabase: $e');
    }
  }
}

