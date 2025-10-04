import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart'; // <--- ¡Importación del archivo generado!

@freezed
class AuthState with _$AuthState {
  // Estado inicial o inactivo
  const factory AuthState.idle() = _Idle;
  
  // Estado mientras se procesa la solicitud de login/logout
  const factory AuthState.loading() = _Loading;
  
  // Estado cuando ocurre un error, llevando el mensaje de error
  const factory AuthState.error(String message) = _Error;

  // Estado cuando el login/logout es exitoso
  const factory AuthState.success() = _Success;
}
