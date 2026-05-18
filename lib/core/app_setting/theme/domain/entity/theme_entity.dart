import 'package:flutter/material.dart';

class ThemeEntity {
  final ThemeMode themeMode;

  const ThemeEntity({
    required this.themeMode,
  });

  bool get isDark => themeMode == ThemeMode.dark;
}