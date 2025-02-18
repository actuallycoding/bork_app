import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';

// A widget that displays an animated paw print icon
class AnimatedPawPrint extends StatefulWidget {
  @override
  AnimatedPawPrintState createState() => AnimatedPawPrintState();
}

class AnimatedPawPrintState extends State<AnimatedPawPrint> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return RotationTransition(
      turns: Tween(begin: -0.1, end: 0.1).animate(_controller),
      child: Icon(
        Icons.pets,
        size: screenHeight * 0.04, // Adjust icon size based on screen height
        color: ColorPalette.pinkPaw, // Use the custom color from the theme
      ),
    );
  }
}
