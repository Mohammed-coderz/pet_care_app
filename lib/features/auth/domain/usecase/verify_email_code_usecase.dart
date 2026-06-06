import '../../../../core/network/api_response.dart';
import '../entity/verify_email_code_entity.dart';
import '../repository/auth_repository.dart';

class VerifyEmailCodeUseCase {
  final AuthRepository authRepository;

  VerifyEmailCodeUseCase({
    required this.authRepository,
  });

  Future<ApiResponse<VerifyEmailCodeEntity>> call({
    required String verificationCode,
  }) async {
    return await authRepository.verifyEmailCode(
      verificationCode: verificationCode,
    );
  }
}