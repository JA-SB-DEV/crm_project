import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crm_project/features/contacts/providers/contact_providers.dart';
import 'package:crm_project/features/contacts/domain/contact.dart';
import 'package:crm_project/features/contacts/presentation/contact_form_modal.dart'; // Importamos el modal


class ContactsScreen extends ConsumerWidget {
  const ContactsScreen({super.key});

  // Muestra el modal de formulario para crear/editar un contacto
  void _showContactForm(BuildContext context, {Contact? contact}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Permite que ocupe casi toda la pantalla
      builder: (_) => ContactFormModal(contact: contact),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Observa el stream de contactos en tiempo real
    final contactsAsync = ref.watch(contactsListStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Contactos'),
        automaticallyImplyLeading: false, // Ocultar el botón de retroceso si es necesario
      ),
      
      body: contactsAsync.when(
        // Cuando hay datos (éxito)
        data: (contacts) {
          if (contacts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.people_outline, size: 80, color: Colors.grey),
                  const Text('No hay contactos registrados.', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () => _showContactForm(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Crear Primer Contacto'),
                  ),
                ],
              ),
            );
          }
          
          // Muestra la lista de contactos
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return ContactListTile(
                contact: contact,
                onEdit: () => _showContactForm(context, contact: contact),
              );
            },
          );
        },
        
        // Mientras carga
        loading: () => const Center(child: CircularProgressIndicator()),
        
        // Si hay un error
        error: (e, stack) => Center(child: Text('Error al cargar contactos: $e')),
      ),
      
      // Botón flotante para crear un nuevo contacto
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showContactForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Widget auxiliar para cada elemento de la lista
class ContactListTile extends ConsumerWidget {
  final Contact contact;
  final VoidCallback onEdit;

  const ContactListTile({required this.contact, required this.onEdit, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Determinar el color del estado
    Color statusColor;
    switch (contact.status) {
      case ContactStatus.lead:
        statusColor = Colors.orange;
        break;
      case ContactStatus.prospecto:
        statusColor = Colors.lightBlue;
        break;
      case ContactStatus.cliente:
        statusColor = Colors.green;
        break;
      case ContactStatus.inactivo:
        statusColor = Colors.red;
        break;
    }
    
    // Muestra el diálogo de confirmación para eliminar
    void _confirmDelete() {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Eliminar Contacto'),
          content: Text('¿Estás seguro de que quieres eliminar a ${contact.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                // Llama al controlador para eliminar
                ref.read(contactsControllerProvider.notifier).deleteContact(contact.id);
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Eliminar'),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.1),
          child: Text(
            contact.name[0].toUpperCase(),
            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${contact.company} | ${contact.email}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Etiqueta de Estado
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                contact.status.name,
                style: TextStyle(fontSize: 12, color: statusColor, fontWeight: FontWeight.w600),
              ),
            ),
            
            // Botón de Edición
            IconButton(
              icon: const Icon(Icons.edit, size: 20, color: Colors.blueAccent),
              onPressed: onEdit,
            ),
            
            // Botón de Eliminación
            IconButton(
              icon: const Icon(Icons.delete, size: 20, color: Colors.red),
              onPressed: _confirmDelete,
            ),
          ],
        ),
        onTap: onEdit, // También abre el formulario al tocar el tile
      ),
    );
  }
}