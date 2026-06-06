import '../../../../core/network/api_response.dart';
import '../entity/login_response_entity.dart';
import '../entity/register_response_entity.dart';
import '../entity/request_email_verification_entity.dart';
import '../entity/verify_email_code_entity.dart';

abstract class AuthRepository {
  Future<ApiResponse<LoginResponseEntity>> login({
    required String login,
    required String password,
    required String deviceInfo,
  });

  Future<ApiResponse<RegisterResponseEntity>> register({
    required Map<String, dynamic> data,
  });

  Future<ApiResponse<RequestEmailVerificationEntity>>
  requestEmailVerification();

  Future<ApiResponse<VerifyEmailCodeEntity>> verifyEmailCode({
    required String verificationCode,
  });
}