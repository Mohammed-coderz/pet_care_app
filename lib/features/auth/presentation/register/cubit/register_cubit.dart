import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/app_const.dart';
import '../../../../../core/storage/secure_storage_helper.dart';
import '../../../domain/usecase/register_usecase.dart';
import '../state/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUsecase registerUsecase;

  RegisterCubit({
    required this.registerUsecase,
  }) : super(RegisterInitialState());

  Future<void> register({
    required Map<String,dynamic> data,
  }) async {
    emit(RegisterLoadingState());

    try {
      final result = await registerUsecase(
       data: data
      );

      if (result.success && result.data != null) {
        await SecureStorageHelper.write(
          key: AppConst.accessTokenKey,
          value: result.data!.accessToken,
        );

        await SecureStorageHelper.write(
          key: AppConst.refreshTokenKey,
          value: result.data!.refreshToken,
        );

        emit(
          RegisterSuccessState(
            message: result.message,
            RegisterResponse: result.data!,
          ),
        );
      } else {
        emit(
          RegisterErrorState(
            message: result.message,
          ),
        );
      }
    } catch (error) {
      emit(
        RegisterErrorState(
          message: error.toString(),
        ),
      );
    }
  }
}