import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:crm_project/core/providers/supabase_client_provider.dart';
import 'package:crm_project/features/contacts/infrastructure/contacts_repository.dart';
import 'package:crm_project/features/contacts/infrastructure/supabase_contacts_repository.dart';
import 'package:crm_project/features/contacts/domain/contact.dart';
import 'package:crm_project/features/contacts/domain/operation_state.dart'; // <-- Importación del estado de operación
import 'package:crm_project/features/auth/providers/auth_providers.dart'; // Para obtener el userId


// 1. Proveedor del Repositorio de Contactos
final contactsRepositoryProvider = Provider<ContactsRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return SupabaseContactsRepository(supabaseClient);
});


// 2. Proveedor que observa la lista de contactos en tiempo real
final contactsListStreamProvider = StreamProvider.autoDispose<List<Contact>>((ref) {
  final repository = ref.watch(contactsRepositoryProvider);
  
  // Obtenemos el ID del usuario actual de Supabase Auth
  final userId = ref.watch(supabaseAuthProvider).currentUser?.id;
  
  if (userId == null) {
    return Stream.value([]);
  }
  
  final contactsStream = repository.watchAllContacts(userId);
  
  // Ordenamos la lista localmente
  return contactsStream.map((contacts) {
    contacts.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return contacts;
  });
});


// 3. Clase StateNotifier (El Controlador de Lógica de UI para operaciones CRUD)
class ContactsController extends StateNotifier<OperationState> {
  final ContactsRepository _repository;
  // Obtenemos el userId a través de un ProviderRef para las operaciones de creación
  final Ref _ref; 

  ContactsController(this._repository, this._ref) : super(const OperationState.idle());

  // Crea o actualiza un contacto
  Future<void> saveContact(Contact contact, {bool isNew = true}) async {
    state = const OperationState.loading();
    try {
      if (isNew) {
        // En la creación, aseguramos que el userId esté en el objeto Contact (Freezed lo hace inmutable)
        final currentUserId = _ref.read(supabaseAuthProvider).currentUser!.id;
        final contactWithUserId = contact.copyWith(userId: currentUserId);

        await _repository.createContact(contactWithUserId);
        state = const OperationState.success();
      } else {
        await _repository.updateContact(contact);
        state = const OperationState.success();
      }
    } catch (e) {
      state = OperationState.error('Error al guardar contacto: ${e.toString().replaceFirst('Exception: ', '')}');
      // Resetea el estado después de un error para permitir reintentos
      await Future.delayed(const Duration(seconds: 3));
      state = const OperationState.idle();
    }
  }

  // Elimina un contacto
  Future<void> deleteContact(String contactId) async {
    state = const OperationState.loading();
    try {
      await _repository.deleteContact(contactId);
      state = const OperationState.success();
    } catch (e) {
      state = OperationState.error('Error al eliminar contacto: ${e.toString().replaceFirst('Exception: ', '')}');
      await Future.delayed(const Duration(seconds: 3));
      state = const OperationState.idle();
    }
  }
  
  // Resetea el estado de la operación (útil para cerrar modales o limpiar UI)
  void resetState() {
    state = const OperationState.idle();
  }
}


// 4. Proveedor del Controlador
final contactsControllerProvider = StateNotifierProvider<ContactsController, OperationState>((ref) {
  final repository = ref.watch(contactsRepositoryProvider);
  // Pasamos 'ref' al controlador para que pueda leer el userId si es necesario
  return ContactsController(repository, ref); 
});
