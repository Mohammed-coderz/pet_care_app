import 'package:flutter/material.dart';

import '../../constant/color_const.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorConst.lightBackground,
    primaryColor: ColorConst.primary,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorConst.primary,
      brightness: Brightness.light,
      primary: ColorConst.primary,
      secondary: ColorConst.secondary,
      tertiary: ColorConst.tertiary,
      surface: ColorConst.lightSurface,
      error: ColorConst.error,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: ColorConst.lightBackground,
      foregroundColor: ColorConst.lightTextPrimary,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
      iconTheme: IconThemeData(
        color: ColorConst.lightTextPrimary,
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 32,
        fontWeight: FontWeight.w800,
      ),
      headlineMedium: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 28,
        fontWeight: FontWeight.w800,
      ),
      headlineSmall: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: ColorConst.lightTextPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        color: ColorConst.lightTextSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        color: ColorConst.lightTextSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConst.primary,
        foregroundColor: ColorConst.white,
        disabledBackgroundColor: ColorConst.primary200,
        disabledForegroundColor: ColorConst.white,
        elevation: 0,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ColorConst.primary,
        side: const BorderSide(
          color: ColorConst.primary,
          width: 1.2,
        ),
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorConst.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      labelStyle: const TextStyle(
        color: ColorConst.lightTextSecondary,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: const TextStyle(
        color: ColorConst.neutral400,
        fontWeight: FontWeight.w400,
      ),
      prefixIconColor: ColorConst.neutral500,
      suffixIconColor: ColorConst.neutral500,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.lightBorder,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.lightBorder,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.primary,
          width: 1.4,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.error,
          width: 1.2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.error,
          width: 1.4,
        ),
      ),
    ),

    cardTheme: CardThemeData(
      color: ColorConst.lightSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: ColorConst.lightBorder,
        ),
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: ColorConst.lightBorder,
      thickness: 1,
    ),

    iconTheme: const IconThemeData(
      color: ColorConst.neutral700,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorConst.darkBackground,
    primaryColor: ColorConst.primary,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorConst.primary,
      brightness: Brightness.dark,
      primary: ColorConst.primary,
      secondary: ColorConst.secondary,
      tertiary: ColorConst.tertiary,
      surface: ColorConst.darkSurface,
      error: ColorConst.error,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: ColorConst.darkBackground,
      foregroundColor: ColorConst.darkTextPrimary,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
      iconTheme: IconThemeData(
        color: ColorConst.darkTextPrimary,
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 32,
        fontWeight: FontWeight.w800,
      ),
      headlineMedium: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 28,
        fontWeight: FontWeight.w800,
      ),
      headlineSmall: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: ColorConst.darkTextPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        color: ColorConst.darkTextSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        color: ColorConst.darkTextSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConst.primary,
        foregroundColor: ColorConst.white,
        disabledBackgroundColor: ColorConst.neutral700,
        disabledForegroundColor: ColorConst.neutral300,
        elevation: 0,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ColorConst.primary300,
        side: const BorderSide(
          color: ColorConst.primary300,
          width: 1.2,
        ),
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorConst.darkSurface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      labelStyle: const TextStyle(
        color: ColorConst.darkTextSecondary,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: const TextStyle(
        color: ColorConst.neutral400,
        fontWeight: FontWeight.w400,
      ),
      prefixIconColor: ColorConst.neutral300,
      suffixIconColor: ColorConst.neutral300,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.darkBorder,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.darkBorder,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.primary,
          width: 1.4,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.error,
          width: 1.2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorConst.error,
          width: 1.4,
        ),
      ),
    ),

    cardTheme: CardThemeData(
      color: ColorConst.darkSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: ColorConst.darkBorder,
        ),
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: ColorConst.darkBorder,
      thickness: 1,
    ),

    iconTheme: const IconThemeData(
      color: ColorConst.neutral300,
    ),
  );
}