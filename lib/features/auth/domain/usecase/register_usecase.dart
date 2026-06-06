import '../../../../core/network/api_response.dart';
import '../entity/register_response_entity.dart';
import '../repository/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository authRepository;

  RegisterUsecase({
    required this.authRepository,
  });

  Future<ApiResponse<RegisterResponseEntity>> call({
    required Map<String,dynamic> data
  }) async {
    return await authRepository.register(
      data: data
    );
  }
}