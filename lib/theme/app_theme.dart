import 'package:flutter/material.dart';

/// Define la identidad visual compartida por todas las pantallas de GameZone.
/// Centralizar los colores evita que cada pantalla utilice tonos diferentes.
class AppColors {
  static const Color background = Color(0xFF090A11);
  static const Color surface = Color(0xFF171824);
  static const Color surfaceLight = Color(0xFF202131);
  static const Color primary = Color(0xFF8150F4);
  static const Color primaryLight = Color(0xFFB18AFF);
  static const Color accent = Color(0xFF43D5D0);
  static const Color text = Color(0xFFF4F1FF);
  static const Color muted = Color(0xFF9997AA);
}

/// Construye el tema oscuro para mantener coherencia visual en toda la app.
class AppTheme {
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.surface,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.text,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surface,
          hintStyle: const TextStyle(color: AppColors.muted),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.surfaceLight),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
        ),
      );
}
