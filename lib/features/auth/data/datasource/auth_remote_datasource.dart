import '../../../../core/constant/api_const.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';
import '../model/login_response_model.dart';

abstract class AuthRemoteDatasource {
  Future<ApiResponse<LoginResponseModel>> login({
    required String login,
    required String password,
    required String deviceInfo,
  });
  Future<ApiResponse<LoginResponseModel>> register({
    required Map<String,dynamic> data,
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
      data: {
        'login': login,
        'password': password,
        'device_info': deviceInfo,
      },
    );

    return ApiResponse<LoginResponseModel>.fromJson(
      response.data,
      fromJson: (data) => LoginResponseModel.fromJson(data),
    );
  }
  @override
  Future<ApiResponse<LoginResponseModel>> register({
    required Map<String,dynamic> data,
  }) async {
    final response = await ApiClient.post(
      endpoint: ApiConst.register,
      data: data,
    );

    return ApiResponse<LoginResponseModel>.fromJson(
      response.data,
      fromJson: (data) => LoginResponseModel.fromJson(data),
    );
  }
}