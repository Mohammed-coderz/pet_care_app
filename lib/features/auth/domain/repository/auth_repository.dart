import '../../../../core/network/api_response.dart';
import '../entity/login_response_entity.dart';

abstract class AuthRepository {
  Future<ApiResponse<LoginResponseEntity>> login({
    required String login,
    required String password,
    required String deviceInfo,
  });
  Future<ApiResponse<LoginResponseEntity>> register({
    required Map<String,dynamic> data,
  });
}