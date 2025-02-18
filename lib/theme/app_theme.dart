import 'package:flutter/material.dart';
import 'color_palette.dart';

// A class that defines the app's theme data
class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData.light().copyWith(
    // Color Scheme
    colorScheme: ColorScheme.light(
        primary: ColorPalette.primary,
        secondary: ColorPalette.secondary,
        surface: ColorPalette.background,
        onPrimary: ColorPalette.buttonText,
        onSecondary: ColorPalette.textPrimary,
        onSurface: ColorPalette.textPrimary),

    // Scaffold background color
    scaffoldBackgroundColor: ColorPalette.background,

    // Text themes
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 16), // Bark Brown
      bodyMedium: TextStyle(color: ColorPalette.textSecondary, fontSize: 14), // Bark Brown
      headlineLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 32, fontWeight: FontWeight.bold), // Bark Brown
      headlineMedium: TextStyle(color: ColorPalette.textPrimary, fontSize: 28), // Bark Brown
      labelLarge: TextStyle(color: ColorPalette.buttonText, fontSize: 16, fontWeight: FontWeight.bold), // Woof White
    ),

    // Button Theme
    buttonTheme: ButtonThemeData(
      buttonColor: ColorPalette.primary, // Paw-sitive Orange
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),

    // ElevatedButton Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.primary, // Paw-sitive Orange
        foregroundColor: ColorPalette.buttonText, // Woof White
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),

    // Icon Theme (if any icons need to follow the color scheme)
    iconTheme: IconThemeData(color: ColorPalette.textPrimary), // Bark Brown
  );

  // Dark Theme (if you plan to add dark mode support)
  static ThemeData darkTheme = ThemeData.dark().copyWith(
    colorScheme: ColorScheme.dark(
        primary: ColorPalette.primary,
        secondary: ColorPalette.secondary,
        surface: ColorPalette.surface,
        onPrimary: ColorPalette.buttonText,
        onSecondary: ColorPalette.textPrimary,
        onSurface: ColorPalette.textPrimary),

    // Scaffold background color
    scaffoldBackgroundColor: ColorPalette.surface,

    // Text themes for dark mode
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 16), // Bark Brown
      bodyMedium: TextStyle(color: ColorPalette.textSecondary, fontSize: 14), // Bark Brown
      headlineLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 32, fontWeight: FontWeight.bold), // Bark Brown
      headlineMedium: TextStyle(color: ColorPalette.textPrimary, fontSize: 28), // Bark Brown
      labelLarge: TextStyle(color: ColorPalette.buttonText, fontSize: 16, fontWeight: FontWeight.bold), // Woof White
    ),

    // ElevatedButton Theme for dark mode
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.primary,
        foregroundColor: ColorPalette.buttonText,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),

    iconTheme: IconThemeData(color: ColorPalette.textPrimary), // Bark Brown
  );

  // Custom Button Styles with Linear Gradient
  static final ButtonStyle primaryButtonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
    shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
    backgroundColor: WidgetStateProperty.resolveWith<Color>(
      (Set<WidgetState> states) {
        return Colors.transparent; // Gradient to be added using decoration
      },
    ),
    foregroundColor: WidgetStateProperty.all(ColorPalette.buttonText), // Woof White
  );

  static final ButtonStyle secondaryButtonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
    shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
    backgroundColor: WidgetStateProperty.resolveWith<Color>(
      (Set<WidgetState> states) {
        return Colors.transparent; // Gradient to be added using decoration
      },
    ),
    foregroundColor: WidgetStateProperty.all(ColorPalette.buttonText), // Woof White
  );
}
