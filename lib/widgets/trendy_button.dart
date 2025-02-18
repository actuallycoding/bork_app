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
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: isPrimary ? ColorPalette.primary : ColorPalette.buttonText,
        borderRadius: BorderRadius.circular(25),
        border: isPrimary ? null : Border.all(color: ColorPalette.primary, width: 2),
      ),
      child: GestureDetector(
        onTap: onPressed,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isPrimary ? ColorPalette.buttonText : ColorPalette.primary,
            ),
          ),
        ),
      ),
    );
  }
}