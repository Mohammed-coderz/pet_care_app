import '../../../domain/entity/request_email_verification_entity.dart';
import '../../../domain/entity/verify_email_code_entity.dart';

abstract class EmailVerificationState {}

class EmailVerificationInitial extends EmailVerificationState {}

class EmailVerificationRequestLoading extends EmailVerificationState {}

class EmailVerificationRequestSuccess extends EmailVerificationState {
  final String message;
  final RequestEmailVerificationEntity requestEmailVerification;

  EmailVerificationRequestSuccess({
    required this.message,
    required this.requestEmailVerification,
  });
}

class EmailVerificationRequestFailure extends EmailVerificationState {
  final String message;

  EmailVerificationRequestFailure({
    required this.message,
  });
}

class EmailVerificationVerifyLoading extends EmailVerificationState {}

class EmailVerificationVerifySuccess extends EmailVerificationState {
  final String message;
  final VerifyEmailCodeEntity verifyEmailCode;

  EmailVerificationVerifySuccess({
    required this.message,
    required this.verifyEmailCode,
  });
}

class EmailVerificationVerifyFailure extends EmailVerificationState {
  final String message;

  EmailVerificationVerifyFailure({
    required this.message,
  });
}