import 'package:flutter/material.dart';

/// CineBook exact color palette from the design specification.
class CineBookColors {
  CineBookColors._();

  static const Color background = Color(0xFF0B0B0F);
  static const Color surface = Color(0xFF17171F);
  static const Color surfaceElevated = Color(0xFF1F1F2B);
  static const Color primary = Color(0xFFE50914);
  static const Color primaryDark = Color(0xFFB20710);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF71717A);

  // Seat states
  static const Color seatAvailable = Color(0xFF363640);
  static const Color seatSelected = Color(0xFFE50914);
  static const Color seatOccupied = Color(0xFF777780);
  static const Color seatPremium = Color(0xFFF5C451);

  // Borders & dividers
  static const Color border = Color(0xFF272732);
  static const Color success = Color(0xFF22C55E);
}

/// 8-point spacing system constants.
class CineBookSpacing {
  CineBookSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
}

class CineBookTheme {
  CineBookTheme._();

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: CineBookColors.primary,
      secondary: CineBookColors.seatPremium,
      surface: CineBookColors.surface,
      onPrimary: CineBookColors.textPrimary,
      onSecondary: CineBookColors.background,
      onSurface: CineBookColors.textPrimary,
      error: CineBookColors.primary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: CineBookColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: CineBookColors.background,
        foregroundColor: CineBookColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: CineBookColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: CineBookColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusLg),
          side: const BorderSide(color: CineBookColors.border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CineBookColors.surface,
        hintStyle: const TextStyle(color: CineBookColors.textSecondary, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
          borderSide: const BorderSide(color: CineBookColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
          borderSide: const BorderSide(color: CineBookColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
          borderSide: const BorderSide(color: CineBookColors.primary, width: 1.5),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: CineBookColors.textPrimary,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: CineBookColors.textPrimary,
          letterSpacing: -0.3,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: CineBookColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: CineBookColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: CineBookColors.textPrimary,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: CineBookColors.textSecondary,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: CineBookColors.textPrimary,
        ),
      ),
      dividerColor: CineBookColors.border,
    );
  }
}
