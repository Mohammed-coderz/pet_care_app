import '../../../domain/entity/register_response_entity.dart';

abstract class RegisterState {}

class RegisterInitialState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}

class RegisterSuccessState extends RegisterState {
  final String message;
  final RegisterResponseEntity registerResponse;

  RegisterSuccessState({
    required this.message,
    required this.registerResponse,
  });
}

class RegisterErrorState extends RegisterState {
  final String message;

  RegisterErrorState({
    required this.message,
  });
}