import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:crm_project/features/auth/infrastructure/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  final sb.GoTrueClient _authClient;

  SupabaseAuthRepository(this._authClient);

  @override
  Stream<sb.AuthState> get authStateChanges => _authClient.onAuthStateChange;

  @override
  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    await _authClient.signInWithPassword(email: email, password: password);
  }

  // NUEVO: Implementación de Registro
  @override
  Future<void> signUpWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final response = await _authClient.signUp(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('El registro falló o se requiere confirmación por correo electrónico.');
    }
  }

  @override
  Future<void> signOut() async {
    await _authClient.signOut();
  }
}