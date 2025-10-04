import 'package:freezed_annotation/freezed_annotation.dart';

part 'operation_state.freezed.dart';

@freezed
class OperationState with _$OperationState {
  // Estado inicial o inactivo
  const factory OperationState.idle() = _Idle;
  
  // Estado mientras se procesa la solicitud
  const factory OperationState.loading() = _Loading;
  
  // Estado cuando ocurre un error, llevando el mensaje de error
  const factory OperationState.error(String message) = _Error;

  // Estado cuando la operación es exitosa
  const factory OperationState.success() = _Success;
}
