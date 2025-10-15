import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary brand (AppBar, accents)
  static const primary = Color(0xFF00B4BF);
  // Buttons and strong CTAs
  static const button = Color(0xFF004961);

  static const background = Colors.white;
  static const textPrimary = Color(0xFF222222);
  static const textSecondary = Color(0xFF00B4BF);
  static const inputBorder = Color(0xFFE5E7EB);
  static const inputFill = Color(0xFFF7F9FA);
  static const chipMale = Color(0xFFE6F9FC);
  static const divider = Color(0xFFF0F0F0);
  static const subtle = Color(0xFFF7F7F7);
  // Error and warning colors for borders and checkbox
  static const error = Color(0xFFE53935);
  static const warning = Color(0xFFFFB300);
  // ✅ NEW COLOR for focused border (assuming 84533f0 was a typo for 4533F0)
  static const focusedBorderColor = Color(0xFF4533F0);
}

ThemeData buildTheme() {
  final baseTextTheme = GoogleFonts.ralewayTextTheme();

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.primary,
      surface: AppColors.background,
      error: AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: baseTextTheme.copyWith(
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        color: AppColors.textSecondary,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.button,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        minimumSize: const Size.fromHeight(56),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      // ✅ MODIFIED: Change focusedBorder color to the new color
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.focusedBorderColor, width: 1.5),
      ),
      // Neutral borders on error to avoid red validator border
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        // You might want this to also use the new focus color, but keeping it neutral as before
        borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.8),
      ),
      hintStyle: const TextStyle(color: AppColors.textSecondary),
      // Still show error text, not error border
      errorStyle: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w600, height: 1.2),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.warning;
        return AppColors.inputBorder;
      }),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      side: const BorderSide(color: AppColors.inputBorder),
    ),
    dialogTheme: const DialogTheme(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
    ),
  );
}