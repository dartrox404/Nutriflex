import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData customapptheme = ThemeData(
    colorScheme: ColorScheme.dark(
      surface: Color(0xffedf1ed),
      primary: Color(0xff010100),
      tertiary: Colors.black,
      secondary: Color(0xffcfcdc2),
      onPrimary: Colors.grey.withValues(alpha: .3),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        height: 1.12,
      ),
      displayMedium: TextStyle(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        height: 1.16,
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        height: 1.22,
      ),
      // Headline
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.28,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      // Title
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.27,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.5,
        letterSpacing: 0.15,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 1.5, letterSpacing: 0.5),
      bodyMedium: TextStyle(fontSize: 14, height: 1.43, letterSpacing: 0.25),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.33,
        letterSpacing: 0.4,
      ), // Label
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      labelMedium: TextStyle(fontSize: 12, height: 1.33, letterSpacing: 0.5),
      labelSmall: TextStyle(fontSize: 11, height: 1.45, letterSpacing: 0.5),
    ),
  );
}
