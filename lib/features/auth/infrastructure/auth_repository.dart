import 'package:supabase_flutter/supabase_flutter.dart' as sb;

abstract class AuthRepository {
  // Observa el estado de autenticación (cambio de usuario o sesión).
  // Usamos sb.AuthState para referirnos al tipo de Supabase y evitar conflictos.
  Stream<sb.AuthState> get authStateChanges; 

  // Iniciar Sesión
  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  });

  // NUEVO: Registrarse
  Future<void> signUpWithEmailPassword({
    required String email,
    required String password,
  });

  // Cerrar Sesión
  Future<void> signOut();
}
