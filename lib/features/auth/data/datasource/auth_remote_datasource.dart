import '../../../../core/constant/api_const.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';
import '../../domain/entity/register_response_entity.dart';
import '../model/login_response_model.dart';
import '../model/register_response_model.dart';
import '../model/request_email_verification_model.dart';
import '../model/verify_email_code_model.dart';

abstract class AuthRemoteDatasource {
  Future<ApiResponse<LoginResponseModel>> login({
    required String login,
    required String password,
    required String deviceInfo,
  });

  Future<ApiResponse<RegisterResponseModel>> register({
    required Map<String, dynamic> data,
  });

  Future<ApiResponse<RequestEmailVerificationModel>> requestEmailVerification();

  Future<ApiResponse<VerifyEmailCodeModel>> verifyEmailCode({
    required String verificationCode,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  @override
  Future<ApiResponse<LoginResponseModel>> login({
    required String login,
    required String password,
    required String deviceInfo,
  }) async {
    final response = await ApiClient.post(
      endpoint: ApiConst.login,
      data: {'login': login, 'password': password, 'device_info': deviceInfo},
    );

    return ApiResponse<LoginResponseModel>.fromJson(
      response.data,
      fromJson: (data) => LoginResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResponse<RegisterResponseModel>> register({
    required Map<String, dynamic> data,
  }) async {
    final response = await ApiClient.post(
      endpoint: ApiConst.register,
      data: data,
    );

    return ApiResponse<RegisterResponseModel>.fromJson(
      response.data,
      fromJson: (data) => RegisterResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResponse<RequestEmailVerificationModel>>
  requestEmailVerification() async {
    final response = await ApiClient.post(
      endpoint: ApiConst.requestEmailVerification,
      data: {},
    );

    return ApiResponse<RequestEmailVerificationModel>.fromJson(
      response.data,
      fromJson: (data) {
        return RequestEmailVerificationModel.fromJson(
          data as Map<String, dynamic>,
        );
      },
    );
  }

  @override
  Future<ApiResponse<VerifyEmailCodeModel>> verifyEmailCode({
    required String verificationCode,
  }) async {
    final response = await ApiClient.post(
      endpoint: ApiConst.verifyEmailCode,
      data: {
        'verification_code': verificationCode,
      },
    );

    return ApiResponse<VerifyEmailCodeModel>.fromJson(
      response.data,
      fromJson: (data) {
        return VerifyEmailCodeModel.fromJson(
          data as Map<String, dynamic>,
        );
      },
    );
  }
}