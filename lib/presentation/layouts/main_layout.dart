import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crm_project/features/auth/providers/auth_providers.dart';
import 'package:crm_project/features/contacts/presentation/contacts_screen.dart'; // Importación de la pantalla real

// --- Placeholder Vistas de Módulos (Solo las no implementadas) ---

// La clase ContactsScreen original ha sido eliminada y reemplazada por la importación.

class OpportunitiesScreen extends StatelessWidget {
  const OpportunitiesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('OPORTUNIDADES (KANBAN)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)));
  }
}

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TAREAS Y ACTIVIDADES', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)));
  }
}
// ----------------------------------------


class MainLayout extends ConsumerStatefulWidget {
  const MainLayout({super.key});

  @override
  ConsumerState<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends ConsumerState<MainLayout> {
  int _selectedIndex = 0; // Índice de la vista seleccionada (0=Contactos, 1=Oportunidades, 2=Tareas)

  // Lista de todas las pantallas
  final List<Widget> _screens = [
    const ContactsScreen(), // <-- Usamos la pantalla real aquí
    const OpportunitiesScreen(),
    const TasksScreen(),
  ];

  // Lista de elementos de navegación
  final List<({String label, IconData icon})> _navItems = [
    (label: 'Contactos', icon: Icons.people_alt),
    (label: 'Oportunidades', icon: Icons.track_changes),
    (label: 'Tareas', icon: Icons.task_alt),
  ];

  void _onSignOut() {
    // Llama al controlador para cerrar sesión
    ref.read(authControllerProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context) {
    // Definimos el punto de quiebre para el diseño adaptable
    // Pantallas mayores a 700px usarán Sidebar
    final isDesktop = MediaQuery.of(context).size.width >= 700;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM - Tu Negocio'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          // Botón de Cerrar Sesión
          TextButton.icon(
            onPressed: _onSignOut,
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text('Salir', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 10),
        ],
      ),
      
      // 1. Mobile (isDesktop = false): Usamos BottomNavigationBar
      bottomNavigationBar: isDesktop
          ? null // No mostrar en escritorio
          : BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              items: _navItems.map((item) {
                return BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  label: item.label,
                );
              }).toList(),
            ),

      // 2. Desktop (isDesktop = true): Usamos un Row con NavigationRail (Sidebar)
      body: SafeArea(
        child: isDesktop
            ? Row(
                children: [
                  // Sidebar (NavigationRail)
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                    labelType: NavigationRailLabelType.all,
                    destinations: _navItems.map((item) {
                      return NavigationRailDestination(
                        icon: Icon(item.icon),
                        label: Text(item.label),
                      );
                    }).toList(),
                    // Diseño
                    minWidth: 50,
                    backgroundColor: Colors.grey.shade50,
                    selectedIconTheme: const IconThemeData(color: Colors.blueAccent),
                    unselectedIconTheme: const IconThemeData(color: Colors.grey),
                  ),
                  
                  const VerticalDivider(thickness: 1, width: 1),
                  
                  // Contenido Principal (ocupa el resto del espacio)
                  Expanded(
                    child: _screens[_selectedIndex],
                  ),
                ],
              )
            // Contenido Principal para Móvil
            : _screens[_selectedIndex],
      ),
    );
  }
}
