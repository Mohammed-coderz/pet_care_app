import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/register_usecase.dart';
import '../state/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUsecase registerUsecase;

  RegisterCubit({
    required this.registerUsecase,
  }) : super(RegisterInitialState());

  Future<void> register({
    required Map<String, dynamic> data,
  }) async {
    emit(RegisterLoadingState());

    try {
      final result = await registerUsecase(
        data: data,
      );

      if (result.success && result.data != null) {
        emit(
          RegisterSuccessState(
            message: result.message,
            registerResponse: result.data!,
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