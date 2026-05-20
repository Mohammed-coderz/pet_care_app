import '../../../domain/entity/login_response_entity.dart';

abstract class RegisterState {}

class RegisterInitialState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}

class RegisterSuccessState extends RegisterState {
  final String message;
  final LoginResponseEntity RegisterResponse;

  RegisterSuccessState({
    required this.message,
    required this.RegisterResponse,
  });
}

class RegisterErrorState extends RegisterState {
  final String message;

  RegisterErrorState({
    required this.message,
  });
}