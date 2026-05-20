import '../../../../core/network/api_response.dart';
import '../entity/login_response_entity.dart';
import '../repository/auth_repository.dart';

class LoginUsecase {
  final AuthRepository authRepository;

  LoginUsecase({
    required this.authRepository,
  });

  Future<ApiResponse<LoginResponseEntity>> call({
    required String login,
    required String password,
    required String deviceInfo,
  }) async {
    return await authRepository.login(
      login: login,
      password: password,
      deviceInfo: deviceInfo,
    );
  }
}