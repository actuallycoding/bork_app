import 'package:flutter/material.dart';
import 'color_palette.dart';

class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData.light().copyWith(
    // Color Scheme
    colorScheme: ColorScheme.light(
      primary: ColorPalette.primary, 
      secondary: ColorPalette.secondary,
      surface: ColorPalette.background, 
      onPrimary: ColorPalette.textPrimary, 
      onSecondary: ColorPalette.textPrimary, 
      onSurface: ColorPalette.textPrimary 
    ),
    
    // Scaffold background color
    scaffoldBackgroundColor: ColorPalette.background,

    // Text themes
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 16),
      bodyMedium: TextStyle(color: ColorPalette.textSecondary, fontSize: 14),
      headlineLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 32, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(color: ColorPalette.textPrimary, fontSize: 28),
      labelLarge: TextStyle(color: ColorPalette.buttonText, fontSize: 16, fontWeight: FontWeight.bold),
    ),

    // Button Theme
    buttonTheme: ButtonThemeData(
      buttonColor: ColorPalette.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),

    // ElevatedButton Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.primary, // Button background color
        foregroundColor: ColorPalette.buttonText, // Text color inside the button
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),

    // Icon Theme (if any icons need to follow the color scheme)
    iconTheme: IconThemeData(color: ColorPalette.textPrimary),
  );

  // Dark Theme (if you plan to add dark mode support)
  static ThemeData darkTheme = ThemeData.dark().copyWith(
    colorScheme: ColorScheme.dark(
      primary: ColorPalette.primary,
      secondary: ColorPalette.secondary,
      surface: ColorPalette.surface,
      onPrimary: ColorPalette.textPrimary,
      onSecondary: ColorPalette.textPrimary,
      onSurface: ColorPalette.textPrimary
    ),
    
    // Scaffold background color
    scaffoldBackgroundColor: ColorPalette.surface,

    // Text themes for dark mode
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 16),
      bodyMedium: TextStyle(color: ColorPalette.textSecondary, fontSize: 14),
      headlineLarge: TextStyle(color: ColorPalette.textPrimary, fontSize: 32, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(color: ColorPalette.textPrimary, fontSize: 28),
      labelLarge: TextStyle(color: ColorPalette.buttonText, fontSize: 16, fontWeight: FontWeight.bold),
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

    iconTheme: IconThemeData(color: ColorPalette.textPrimary),
  );
}



