import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';

class TrendyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;

  const TrendyButton({
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor =
        isDark ? ColorPalette.secondary : ColorPalette.tertiary;
    final secondaryColor =
        isDark ? ColorPalette.darkSurface : ColorPalette.surface;
    final secondaryTextColor =
        isDark ? ColorPalette.secondary : ColorPalette.tertiary;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: isPrimary ? primaryColor : secondaryColor,
        borderRadius: BorderRadius.circular(25),
        border: isPrimary
            ? null
            : Border.all(
                color: isDark ? ColorPalette.secondary : ColorPalette.tertiary,
                width: 2,
              ),
      ),
      child: GestureDetector(
        onTap: onPressed,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isPrimary
                  ? (isDark
                      ? ColorPalette.darkBackground
                      : ColorPalette.buttonText)
                  : secondaryTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
