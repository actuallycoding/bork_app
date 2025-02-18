import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';

// A custom button widget with trendy design
class TrendyButton extends StatelessWidget {
  final String text; // Button text
  final VoidCallback onPressed; // Callback when button is pressed
  final bool isPrimary; // Determines if the button is primary or secondary

  const TrendyButton({
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isPrimary ? ColorPalette.primary : ColorPalette.lightBackground,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          border: isPrimary ? null : Border.all(color: ColorPalette.primary, width: 2),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isPrimary ? ColorPalette.lightBackground : ColorPalette.primary,
            ),
          ),
        ),
      ),
    );
  }
}