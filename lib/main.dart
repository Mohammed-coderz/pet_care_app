import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocProvider, BlocBuilder, ReadContext;
import 'package:pet_care/core/utils/responsive.dart';

import 'core/app_setting/theme/app_theme.dart';
import 'core/app_setting/theme/data/datasource/theme_local_datasource.dart';
import 'core/app_setting/theme/data/repository/theme_repository_impl.dart';
import 'core/app_setting/theme/domain/usecase/get_theme_usecase.dart';
import 'core/app_setting/theme/domain/usecase/save_theme_usecase.dart';
import 'core/app_setting/theme/presentation/cubit/theme_cubit.dart';
import 'core/app_setting/theme/presentation/cubit/theme_state.dart';
import 'core/constant/app_const.dart';
import 'core/network/api_client.dart';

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

  ///
  runApp(
    BlocProvider(
      create: (_) => ThemeCubit(
        getThemeUsecase: getThemeUsecase,
        saveThemeUsecase: saveThemeUsecase,
      )..loadTheme(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          title: AppConst.appName,

          debugShowCheckedModeBanner: false,

          theme: AppTheme.lightTheme,

          darkTheme: AppTheme.darkTheme,

          themeMode: state.themeMode,

          home: const ThemeTestScreen(),
        );
      },
    );
  }
}

class ThemeTestScreen extends StatelessWidget {
  const ThemeTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet Care'),

        actions: [
          IconButton(
            onPressed: () {
              themeCubit.toggleTheme();
            },

            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Welcome to Pet Care',

              style: Theme.of(context).textTheme.headlineSmall,
            ),

            SizedBox(height: responsiveHeight(context, 16)),

            Text(
              'Your pet care journey starts here.',

              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: responsiveHeight(context, 24)),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',

                hintText: 'Enter your email',

                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),

            SizedBox(height: responsiveHeight(context, 16)),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Password',

                hintText: 'Enter your password',

                prefixIcon: Icon(Icons.lock_outline),
              ),

              obscureText: true,
            ),

            const SizedBox(height: 24),

            ElevatedButton(onPressed: () {}, child: const Text('Login')),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {},

              child: const Text('Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}
