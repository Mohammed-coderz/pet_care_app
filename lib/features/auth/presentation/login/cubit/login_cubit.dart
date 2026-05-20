import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constant/app_const.dart';
import '../../../../../core/storage/secure_storage_helper.dart';
import '../../../domain/usecase/login_usecase.dart';
import '../state/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase loginUsecase;

  LoginCubit({
    required this.loginUsecase,
  }) : super(LoginInitialState());

  Future<void> login({
    required String login,
    required String password,
  }) async {
    emit(LoginLoadingState());

    try {
      final result = await loginUsecase(
        login: login,
        password: password,
        deviceInfo: 'Flutter App',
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
          LoginSuccessState(
            message: result.message,
            loginResponse: result.data!,
          ),
        );
      } else {
        emit(
          LoginErrorState(
            message: result.message,
          ),
        );
      }
    } catch (error) {
      emit(
        LoginErrorState(
          message: error.toString(),
        ),
      );
    }
  }
}