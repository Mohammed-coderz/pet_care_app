import 'package:flutter/material.dart';

abstract class ThemeState {
  final ThemeMode themeMode;

  const ThemeState({
    required this.themeMode,
  });
}

class ThemeInitialState extends ThemeState {
  const ThemeInitialState()
      : super(
    themeMode: ThemeMode.light,
  );
}

class ThemeLoadingState extends ThemeState {
  const ThemeLoadingState({
    required super.themeMode,
  });
}

class ThemeLoadedState extends ThemeState {
  const ThemeLoadedState({
    required super.themeMode,
  });
}

class ThemeErrorState extends ThemeState {
  final String message;

  const ThemeErrorState({
    required this.message,
    required super.themeMode,
  });
}