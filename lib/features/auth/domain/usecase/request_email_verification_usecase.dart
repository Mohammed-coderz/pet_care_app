import 'package:pet_care/features/auth/domain/repository/auth_repository.dart';

import '../../../../core/network/api_response.dart';
import '../entity/request_email_verification_entity.dart';

class RequestEmailVerificationUseCase {
  final AuthRepository authRepository;

  RequestEmailVerificationUseCase({
    required this.authRepository,
  });

  Future<ApiResponse<RequestEmailVerificationEntity>> call() async {
    return await authRepository.requestEmailVerification();
  }
}