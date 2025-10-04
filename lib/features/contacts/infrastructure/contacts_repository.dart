import 'package:crm_project/features/contacts/domain/contact.dart';

abstract class ContactsRepository {
  // 1. Crear un nuevo contacto
  Future<Contact> createContact(Contact contact);

  // 2. Leer/Observar todos los contactos de un usuario (usamos Stream para tiempo real)
  Stream<List<Contact>> watchAllContacts(String userId);

  // 3. Obtener un contacto por ID
  Future<Contact?> getContactById(String contactId);
  
  // 4. Actualizar un contacto
  Future<void> updateContact(Contact contact);

  // 5. Eliminar un contacto
  Future<void> deleteContact(String contactId);
}

