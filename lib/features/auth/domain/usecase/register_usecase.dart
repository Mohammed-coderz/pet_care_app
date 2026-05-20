import '../../../../core/network/api_response.dart';
import '../entity/login_response_entity.dart';
import '../repository/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository authRepository;

  RegisterUsecase({
    required this.authRepository,
  });

  Future<ApiResponse<LoginResponseEntity>> call({
    required Map<String,dynamic> data
  }) async {
    return await authRepository.register(
      data: data
    );
  }
}