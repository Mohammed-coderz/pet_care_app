import '../../../../core/network/api_response.dart';
import '../../domain/entity/login_response_entity.dart';
import '../../domain/entity/register_response_entity.dart';
import '../../domain/entity/request_email_verification_entity.dart';
import '../../domain/entity/verify_email_code_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource});

  @override
  Future<ApiResponse<LoginResponseEntity>> login({
    required String login,
    required String password,
    required String deviceInfo,
  }) async {
    return await authRemoteDatasource.login(
      login: login,
      password: password,
      deviceInfo: deviceInfo,
    );
  }

  @override
  Future<ApiResponse<RegisterResponseEntity>> register({
    required Map<String, dynamic> data,
  }) async {
    return await authRemoteDatasource.register(data: data);
  }

  @override
  Future<ApiResponse<RequestEmailVerificationEntity>>
  requestEmailVerification() async {
    return await authRemoteDatasource.requestEmailVerification();
  }

  @override
  Future<ApiResponse<VerifyEmailCodeEntity>> verifyEmailCode({
    required String verificationCode,
  }) async {
    return await authRemoteDatasource.verifyEmailCode(
      verificationCode: verificationCode,
    );
  }
}
