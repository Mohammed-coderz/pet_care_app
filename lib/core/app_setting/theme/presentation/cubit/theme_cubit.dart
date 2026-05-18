import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entity/theme_entity.dart';
import '../../domain/usecase/get_theme_usecase.dart';
import '../../domain/usecase/save_theme_usecase.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final GetThemeUsecase getThemeUsecase;
  final SaveThemeUsecase saveThemeUsecase;

  ThemeCubit({
    required this.getThemeUsecase,
    required this.saveThemeUsecase,
  }) : super(const ThemeInitialState());

  Future<void> loadTheme() async {
    emit(
      ThemeLoadingState(
        themeMode: state.themeMode,
      ),
    );

    try {
      final themeEntity = await getThemeUsecase();

      emit(
        ThemeLoadedState(
          themeMode: themeEntity.themeMode,
        ),
      );
    } catch (error) {
      emit(
        ThemeErrorState(
          message: error.toString(),
          themeMode: state.themeMode,
        ),
      );
    }
  }

  Future<void> changeTheme(ThemeMode themeMode) async {
    try {
      final themeEntity = ThemeEntity(
        themeMode: themeMode,
      );

      await saveThemeUsecase(
        themeEntity: themeEntity,
      );

      emit(
        ThemeLoadedState(
          themeMode: themeMode,
        ),
      );
    } catch (error) {
      emit(
        ThemeErrorState(
          message: error.toString(),
          themeMode: state.themeMode,
        ),
      );
    }
  }

  Future<void> toggleTheme() async {
    if (state.themeMode == ThemeMode.dark) {
      await changeTheme(ThemeMode.light);
    } else {
      await changeTheme(ThemeMode.dark);
    }
  }

  bool get isDark => state.themeMode == ThemeMode.dark;
}