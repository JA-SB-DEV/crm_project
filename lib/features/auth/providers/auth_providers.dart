import 'package:flutter_riverpod/flutter_riverpod.dart';
// Ocultamos el AuthState de supabase_flutter para usar nuestro modelo de Freezed
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import 'package:crm_project/core/providers/supabase_client_provider.dart'; 
import 'package:crm_project/features/auth/infrastructure/supabase_auth_repository.dart'; 
import 'package:crm_project/features/auth/infrastructure/auth_repository.dart';
import 'package:crm_project/features/auth/domain/auth_state.dart'; 


// 1. Proveedor del Repositorio de Autenticación
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authClient = ref.watch(supabaseAuthProvider); 
  return SupabaseAuthRepository(authClient);
});

// 2. Proveedor del Estado de Autenticación (Supabase)
// Este proveedor observa el stream de Supabase (sb.AuthState)
final authStateChangesProvider = StreamProvider<sb.AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});


// 3. Clase StateNotifier (El Controlador de Lógica de UI)
class AuthController extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(const AuthState.idle());

  Future<void> signIn(String email, String password) async {
    state = const AuthState.loading();
    
    try {
      await _repository.signInWithEmailPassword(
        email: email,
        password: password,
      );
      
      state = const AuthState.success();
      
    } catch (e) {
      state = AuthState.error(e.toString().replaceFirst('Exception: ', ''));
      
      await Future.delayed(const Duration(seconds: 3));
      state = const AuthState.idle(); 
    }
  }
  
  // NUEVO: Método de Registro (SignUp)
  Future<void> signUp(String email, String password) async {
    state = const AuthState.loading();
    
    try {
      await _repository.signUpWithEmailPassword(
        email: email,
        password: password,
      );
      
      // Si el registro es exitoso, Supabase inicia la sesión automáticamente.
      state = const AuthState.success();
      
    } catch (e) {
      state = AuthState.error(e.toString().replaceFirst('Exception: ', ''));
      
      await Future.delayed(const Duration(seconds: 3));
      state = const AuthState.idle(); 
    }
  }

  Future<void> signOut() async {
    state = const AuthState.loading();
    try {
      await _repository.signOut();
      state = const AuthState.success();
    } catch (e) {
      state = AuthState.error(e.toString().replaceFirst('Exception: ', ''));
      await Future.delayed(const Duration(seconds: 3));
      state = const AuthState.idle(); 
    }
  }
}

// 4. Proveedor del Controlador
final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthController(repository);
});
