import 'package:flutter/material.dart';
import 'app_constants.dart';

/// Premium dark theme with vibrant yellow accents
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: AppConstants.bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: AppConstants.taxiYellow,
        secondary: AppConstants.taxiAmber,
        surface: AppConstants.bgCard,
        onSurface: AppConstants.textWhite,
        onPrimary: Colors.black,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppConstants.textWhite,
        ),
        iconTheme: IconThemeData(color: AppConstants.textWhite),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppConstants.textWhite),
        headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppConstants.textWhite),
        headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppConstants.textWhite),
        bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppConstants.textWhite),
        bodyMedium: TextStyle(fontSize: 14, color: AppConstants.textLight),
        bodySmall: TextStyle(fontSize: 12, color: AppConstants.textMuted),
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black),
      ),
    );
  }
}
