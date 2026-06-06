import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_care/features/auth/domain/usecase/register_usecase.dart';
import 'package:pet_care/features/auth/presentation/register/cubit/register_cubit.dart';
import 'package:pet_care/features/splash/presentation/view/splash_screen.dart';

import 'core/app_setting/theme/app_theme.dart';
import 'core/app_setting/theme/data/datasource/theme_local_datasource.dart';
import 'core/app_setting/theme/data/repository/theme_repository_impl.dart';
import 'core/app_setting/theme/domain/usecase/get_theme_usecase.dart';
import 'core/app_setting/theme/domain/usecase/save_theme_usecase.dart';
import 'core/app_setting/theme/presentation/cubit/theme_cubit.dart';
import 'core/app_setting/theme/presentation/cubit/theme_state.dart';
import 'core/constant/app_const.dart';
import 'core/network/api_client.dart';
import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/auth/domain/usecase/login_usecase.dart';
import 'features/auth/domain/usecase/request_email_verification_usecase.dart';
import 'features/auth/domain/usecase/verify_email_code_usecase.dart';
import 'features/auth/presentation/email_verification/cubit/email_verification_cubit.dart';
import 'features/auth/presentation/login/cubit/login_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ApiClient.init();

  /// Theme dependency injection
  /// We create these objects manually to follow Clean Architecture structure:
  /// 1. Repository needs a DataSource
  /// 2. UseCases need a Repository
  /// 3. Cubit needs UseCases
  /// Flow:
  /// DataSource -> Repository -> UseCases -> Cubit
  // theme datasource
  final themeLocalDatasource = ThemeLocalDatasourceImpl();
  // theme repo
  final themeRepository = ThemeRepositoryImpl(
    themeLocalDatasource: themeLocalDatasource,
  );
  // theme use cases
  final getThemeUsecase = GetThemeUsecase(themeRepository: themeRepository);
  final saveThemeUsecase = SaveThemeUsecase(themeRepository: themeRepository);

  // =========================
  // Auth dependencies
  // =========================
  final authRemoteDatasource = AuthRemoteDatasourceImpl();
  final authRepository = AuthRepositoryImpl(
    authRemoteDatasource: authRemoteDatasource,
  );
  final loginUsecase = LoginUsecase(
    authRepository: authRepository,
  );
  final registerUsecase = RegisterUsecase(
    authRepository: authRepository,
  );
  final requestEmailVerificationUseCase = RequestEmailVerificationUseCase(
    authRepository: authRepository,
  );
  final verifyEmailCodeUseCase = VerifyEmailCodeUseCase(
    authRepository: authRepository,
  );
  ///
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(
            getThemeUsecase: getThemeUsecase,
            saveThemeUsecase: saveThemeUsecase,
          )..loadTheme(),
        ),
        BlocProvider(
          create: (_) => LoginCubit(
            loginUsecase: loginUsecase,
          ),
        ),
        BlocProvider(
          create: (_) => RegisterCubit(
            registerUsecase: registerUsecase,
          ),
        ),
        BlocProvider(
          create: (_) => EmailVerificationCubit(
            requestEmailVerificationUseCase: requestEmailVerificationUseCase,
            verifyEmailCodeUseCase: verifyEmailCodeUseCase,
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return MaterialApp(
              title: AppConst.appName,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: state.themeMode,
              home: child,
            );
          },
        );
      },
      child: const SplashScreen(),
    );
  }
}
