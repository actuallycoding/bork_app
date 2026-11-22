import 'package:flutter/material.dart';
import 'color_palette.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData.light().copyWith(
    colorScheme: ColorScheme.light(
      primary: ColorPalette.tertiary,
      secondary: ColorPalette.secondary,
      tertiary: ColorPalette.primary,
      surface: ColorPalette.surface,
      onPrimary: ColorPalette.buttonText,
      onSecondary: ColorPalette.textPrimary,
      onSurface: ColorPalette.textPrimary,
    ),
    scaffoldBackgroundColor: ColorPalette.background,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 16),
      bodyMedium: TextStyle(color: ColorPalette.textSecondary, fontSize: 14),
      headlineLarge: TextStyle(
        color: ColorPalette.textPrimary,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(color: ColorPalette.textPrimary, fontSize: 28),
      labelLarge: TextStyle(
        color: ColorPalette.buttonText,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: ColorPalette.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.tertiary,
        foregroundColor: ColorPalette.buttonText,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),
    iconTheme: IconThemeData(color: ColorPalette.textPrimary),
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    colorScheme: ColorScheme.dark(
      primary: ColorPalette.secondary,
      secondary: ColorPalette.secondary,
      tertiary: ColorPalette.primary,
      surface: ColorPalette.darkSurface,
      onPrimary: ColorPalette.darkBackground,
      onSecondary: ColorPalette.darkBackground,
      onSurface: ColorPalette.darkTextPrimary,
    ),
    scaffoldBackgroundColor: ColorPalette.darkBackground,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.darkTextPrimary, fontSize: 16),
      bodyMedium:
          TextStyle(color: ColorPalette.darkTextSecondary, fontSize: 14),
      headlineLarge: TextStyle(
        color: ColorPalette.darkTextPrimary,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium:
          TextStyle(color: ColorPalette.darkTextPrimary, fontSize: 28),
      labelLarge: TextStyle(
        color: ColorPalette.buttonText,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.secondary,
        foregroundColor: ColorPalette.darkBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),
    iconTheme: IconThemeData(color: ColorPalette.darkTextPrimary),
  );

  static final ButtonStyle primaryButtonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(
        EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
    shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
    backgroundColor: WidgetStateProperty.all(Colors.transparent),
    foregroundColor: WidgetStateProperty.all(ColorPalette.buttonText),
  );

  static final ButtonStyle secondaryButtonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(
        EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
    shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
    backgroundColor: WidgetStateProperty.all(Colors.transparent),
    foregroundColor: WidgetStateProperty.all(ColorPalette.buttonText),
  );
}
