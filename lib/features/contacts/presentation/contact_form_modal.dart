import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crm_project/features/contacts/domain/contact.dart';
import 'package:crm_project/features/contacts/providers/contact_providers.dart';
import 'package:crm_project/features/contacts/domain/operation_state.dart';

class ContactFormModal extends ConsumerStatefulWidget {
  final Contact?
  contact; // Si es null, estamos creando; si tiene valor, estamos editando

  const ContactFormModal({this.contact, super.key});

  @override
  ConsumerState<ContactFormModal> createState() => _ContactFormModalState();
}

class _ContactFormModalState extends ConsumerState<ContactFormModal> {
  final _formKey = GlobalKey<FormState>();

  // Controladores y estado para los campos del formulario
  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late ContactStatus _selectedStatus;

  // Si estamos editando o creando
  late final bool isEditing;

  @override
  void initState() {
    super.initState();
    isEditing = widget.contact != null;

    // Inicializar controladores con valores existentes si estamos editando
    _nameController = TextEditingController(text: widget.contact?.name ?? '');
    _companyController = TextEditingController(
      text: widget.contact?.company ?? '',
    );
    _emailController = TextEditingController(text: widget.contact?.email ?? '');
    _phoneController = TextEditingController(text: widget.contact?.phone ?? '');
    _selectedStatus =
        widget.contact?.status ?? ContactStatus.lead; // Estado por defecto
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // 1. Crear el objeto Contacto a guardar
      final newContact =
          widget.contact?.copyWith(
            name: _nameController.text.trim(),
            company: _companyController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            status: _selectedStatus,
          ) ??
          Contact(
            // Si es nuevo, inicializamos todos los campos requeridos
            id: '', // Supabase lo ignorará y asignará un UUID
            userId: '', // El controlador lo llenará automáticamente
            name: _nameController.text.trim(),
            company: _companyController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            status: _selectedStatus,
            createdAt: DateTime.now(), // Se usará la fecha actual si es nuevo
          );

      // 2. Llamar al controlador para guardar
      await ref
          .read(contactsControllerProvider.notifier)
          .saveContact(newContact, isNew: !isEditing);
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Observar el estado de la operación (loading, error, success)
    ref.listen<OperationState>(contactsControllerProvider, (previous, next) {
      next.when(
        idle: () {},
        loading: () {},
        error: (message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $message'),
              backgroundColor: Colors.red,
            ),
          );
        },
        success: () {
          // Si la operación fue exitosa, cerramos el modal
          Navigator.of(context).pop();
          // Opcional: Mostrar un mensaje de éxito
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Contacto ${isEditing ? 'actualizado' : 'creado'} con éxito!',
              ),
            ),
          );
          // Importante: Reseteamos el estado del controlador para futuras operaciones
          ref.read(contactsControllerProvider.notifier).resetState();
        },
      );
    });

    final operationState = ref.watch(contactsControllerProvider);
    final isLoading = operationState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    return Padding(
      // Padding para evitar que el teclado cubra los campos
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEditing ? 'Editar Contacto' : 'Crear Nuevo Contacto',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const Divider(),
              const SizedBox(height: 16),

              // Campo Nombre
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre Completo',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'El nombre es requerido.'
                    : null,
              ),
              const SizedBox(height: 16),

              // Campo Empresa
              TextFormField(
                controller: _companyController,
                decoration: const InputDecoration(
                  labelText: 'Empresa',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'La empresa es requerida.'
                    : null,
              ),
              const SizedBox(height: 16),

              // Campo Email
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || !value.contains('@')
                    ? 'Ingrese un email válido.'
                    : null,
              ),
              const SizedBox(height: 16),

              // Campo Teléfono
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Campo de Estado (Dropdown)
              DropdownButtonFormField<ContactStatus>(
                value: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Estado',
                  border: OutlineInputBorder(),
                ),
                items: ContactStatus.values.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedStatus = value;
                    });
                  }
                },
                validator: (value) =>
                    value == null ? 'Seleccione un estado.' : null,
              ),
              const SizedBox(height: 30),

              // Botón de Guardar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: isLoading ? null : _submitForm,
                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(isEditing ? Icons.save : Icons.add),
                  label: Text(isEditing ? 'Guardar Cambios' : 'Crear Contacto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
