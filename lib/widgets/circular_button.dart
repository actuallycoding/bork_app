import 'package:bork_app/theme/color_palette.dart'; 
import 'package:flutter/material.dart';

class CircularButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final Color iconColor;
  final List<Color> gradientColors; // Use a list of colors for the gradient

  CircularButton({
    required this.onPressed,
    required this.icon,
    this.iconColor = Colors.white,
    this.gradientColors = const [ColorPalette.primary, ColorPalette.secondary], // Default gradient colors
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60.0, // Set the width of the button
      height: 60.0, // Set the height of the button
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors, // Define gradient colors
          begin: Alignment.topLeft, // Gradient start point
          end: Alignment.bottomRight, // Gradient end point
        ),
        shape: BoxShape.circle, // Make it a circle
      ),
      child: InkWell(
        onTap: onPressed,
        child: Center(
          child: Icon(
            icon,
            color: iconColor, // Set the icon color
          ),
        ),
      ),
    );
  }
}
