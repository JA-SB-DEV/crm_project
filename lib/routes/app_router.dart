import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Importar proveedores de autenticación de Supabase (ya definidos)
import 'package:crm_project/core/providers/supabase_client_provider.dart';

// Importar Vistas de los módulos (las crearemos después como placeholders)
import 'package:crm_project/features/auth/presentation/login_page.dart';
import 'package:crm_project/presentation/layouts/main_layout.dart'; // Layout principal (home)


// 1. Proveedor de GoRouter: Centraliza la configuración de la navegación
final routerProvider = Provider<GoRouter>((ref) {
  // Observa el estado del usuario de Supabase
  final auth = ref.watch(supabaseAuthProvider);

  return GoRouter(
    // URL de inicio
    initialLocation: '/',
    
    // Lista de rutas
    routes: [
      // Ruta principal que usa nuestro Layout adaptable
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const MainLayout(), // La vista principal de la app
      ),
      // Ruta de autenticación
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(), // Vista de Login
      ),
      // Podríamos añadir más rutas aquí: /contacts, /opportunities, etc.
    ],

    // 2. Lógica de Redirección (el corazón de la autenticación)
    redirect: (context, state) {
      // Verifica si el usuario está actualmente logueado (sesión activa)
      final isLoggedIn = auth.currentUser != null; 

      // Rutas a las que el usuario puede acceder sin estar logueado
      final isLoggingIn = state.matchedLocation == '/login';
      
      // Si el usuario NO está logueado y NO está en la página de login,
      // redirige a /login.
      if (!isLoggedIn && !isLoggingIn) {
        return '/login';
      }

      // Si el usuario SÍ está logueado y está intentando ir a /login,
      // redirige a la página principal (/)
      if (isLoggedIn && isLoggingIn) {
        return '/';
      }

      // No hay redirección, permite que la navegación continúe
      return null;
    },
  );
});