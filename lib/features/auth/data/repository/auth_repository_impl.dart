import '../../../../core/network/api_response.dart';
import '../../domain/entity/login_response_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
  });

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
  Future<ApiResponse<LoginResponseEntity>> register({
    required Map<String,dynamic> data,
  }) async {
    return await authRemoteDatasource.register(
     data: data
    );
  }
}