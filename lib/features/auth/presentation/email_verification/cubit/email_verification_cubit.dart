import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/request_email_verification_usecase.dart';
import '../../../domain/usecase/verify_email_code_usecase.dart';
import '../state/email_verification_state.dart';

class EmailVerificationCubit extends Cubit<EmailVerificationState> {
  final RequestEmailVerificationUseCase requestEmailVerificationUseCase;
  final VerifyEmailCodeUseCase verifyEmailCodeUseCase;

  EmailVerificationCubit({
    required this.requestEmailVerificationUseCase,
    required this.verifyEmailCodeUseCase,
  }) : super(EmailVerificationInitial());

  Future<void> requestEmailVerification() async {
    emit(EmailVerificationRequestLoading());

    try {
      final result = await requestEmailVerificationUseCase();

      if (result.success && result.data != null) {
        emit(
          EmailVerificationRequestSuccess(
            message: result.message,
            requestEmailVerification: result.data!,
          ),
        );
      } else {
        emit(
          EmailVerificationRequestFailure(
            message: result.message,
          ),
        );
      }
    } catch (error) {
      emit(
        EmailVerificationRequestFailure(
          message: error.toString(),
        ),
      );
    }
  }

  Future<void> verifyEmailCode({
    required String verificationCode,
  }) async {
    emit(EmailVerificationVerifyLoading());

    try {
      final result = await verifyEmailCodeUseCase(
        verificationCode: verificationCode,
      );

      if (result.success && result.data != null) {
        emit(
          EmailVerificationVerifySuccess(
            message: result.message,
            verifyEmailCode: result.data!,
          ),
        );
      } else {
        emit(
          EmailVerificationVerifyFailure(
            message: result.message,
          ),
        );
      }
    } catch (error) {
      emit(
        EmailVerificationVerifyFailure(
          message: error.toString(),
        ),
      );
    }
  }
}