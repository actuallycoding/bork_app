import 'package:flutter/material.dart';

import 'app_dimensions.dart';
import 'color_palette.dart';

class AppTheme {
  const AppTheme._();

  static final ThemeData lightTheme = _buildTheme(false);
  static final ThemeData darkTheme = _buildTheme(true);

  static ThemeData _buildTheme(bool isDark) {
    final baseTheme = isDark ? ThemeData.dark() : ThemeData.light();

    final background =
        isDark ? ColorPalette.darkBackground : ColorPalette.background;

    final surface = isDark ? ColorPalette.darkSurface : ColorPalette.surface;

    final textPrimary =
        isDark ? ColorPalette.darkTextPrimary : ColorPalette.textPrimary;

    final textSecondary =
        isDark ? ColorPalette.darkTextSecondary : ColorPalette.textSecondary;

    final headingText =
        isDark ? ColorPalette.darkHeadingText : ColorPalette.headingText;

    final primary = isDark ? ColorPalette.darkPrimary : ColorPalette.tertiary;

    final onPrimary =
        isDark ? ColorPalette.darkBackground : ColorPalette.buttonText;

    final colorScheme = baseTheme.colorScheme.copyWith(
      primary: primary,
      secondary: ColorPalette.secondary,
      tertiary: ColorPalette.primary,
      surface: surface,
      onPrimary: onPrimary,
      onSecondary:
          isDark ? ColorPalette.darkBackground : ColorPalette.textPrimary,
      onSurface: textPrimary,
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        AppDimensions.radiusLarge,
      ),
    );

    const buttonPadding = EdgeInsets.symmetric(
      vertical: AppDimensions.spacingM,
      horizontal: AppDimensions.spacingL,
    );

    const buttonTextStyle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w600,
    );

    return baseTheme.copyWith(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,

      // Typography
      textTheme: baseTheme.textTheme.copyWith(
        bodyLarge: TextStyle(
          color: textPrimary,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
        ),
        headlineLarge: TextStyle(
          color: headingText,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: headingText,
          fontSize: 28,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: headingText,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        labelLarge: TextStyle(
          color: textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: TextStyle(
          color: textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),

      // Primary buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size(
            0,
            AppDimensions.buttonHeight,
          ),
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: buttonTextStyle,
        ),
      ),

      // Secondary buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(
            0,
            AppDimensions.buttonHeight,
          ),
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: buttonTextStyle,
          side: BorderSide(
            color: primary,
            width: AppDimensions.borderWidth,
          ),
        ),
      ),

      // Text actions
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: buttonTextStyle,
        ),
      ),

      // Icon actions
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: primary,
        ),
      ),

      // Text input fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: _inputBorder(Colors.transparent),
        enabledBorder: _inputBorder(
          ColorPalette.accent,
        ),
        focusedBorder: _inputBorder(
          primary,
          width: AppDimensions.focusedBorderWidth,
        ),
        errorBorder: _inputBorder(
          colorScheme.error,
        ),
        focusedErrorBorder: _inputBorder(
          colorScheme.error,
          width: AppDimensions.focusedBorderWidth,
        ),
        disabledBorder: _inputBorder(
          colorScheme.onSurface.withValues(alpha: 0.12),
        ),
        labelStyle: TextStyle(
          color: textSecondary,
        ),
        hintStyle: TextStyle(
          color: textSecondary,
        ),
      ),

      // Icons
      iconTheme: IconThemeData(
        color: textPrimary,
      ),

      // Loading indicators
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
      ),
    );
  }

  static OutlineInputBorder _inputBorder(
    Color color, {
    double width = AppDimensions.borderWidth,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppDimensions.radiusLarge,
      ),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }
}
