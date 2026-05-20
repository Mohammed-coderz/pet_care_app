import '../../../domain/entity/login_response_entity.dart';

abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {
  final String message;
  final LoginResponseEntity loginResponse;

  LoginSuccessState({
    required this.message,
    required this.loginResponse,
  });
}

class LoginErrorState extends LoginState {
  final String message;

  LoginErrorState({
    required this.message,
  });
}