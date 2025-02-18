import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/widgets/gradient_button.dart';
import 'package:bork_app/widgets/animated_paw_prints.dart';
import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

// Adjust font size based on screen height

class WelcomePage extends StatelessWidget {
  static final Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Image
                SizedBox(
                  width: screenSize.width * 0.5,
                  height: screenSize.height * 0.3,
                  child: Image.asset(iconRoundPath),
                ),
                SizedBox(height: screenSize.height * 0.03),
                // Title and Paw Print in a Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      welcomeTitle,
                      style: TextStyle(
                        fontSize: screenSize.height * 0.03, // Adjust font size based on screen height
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: screenSize.width * 0.02), // Space between title and paw print
                    AnimatedPawPrint(),
                  ],
                ),
                SizedBox(height: screenSize.height * 0.02),
                Text(
                  welcomeDescription,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenSize.height * 0.02,
                  ),
                ),
                SizedBox(height: screenSize.height * 0.03),
                // First Button with Gradient
                GradientButton(
                  onPressed: () {
                    // Log In button pressed
                    logger.i('Log In button pressed');
                  },
                  gradientColors: [ColorPalette.secondary, ColorPalette.primary],
                  child: SizedBox(
                    width: screenSize.width * 0.8,
                    child: Center(
                      child: Text(
                        'Log In',
                        style: TextStyle(fontSize: screenSize.height * 0.02), // Adjust font size based on screen height
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenSize.height * 0.02),
                // Second Button with Gradient
                GradientButton(
                  onPressed: () {
                    // Sign Up button pressed
                    logger.i('Sign Up button pressed');
                  },
                  gradientColors: [ColorPalette.secondary, ColorPalette.tertiary],
                  child: SizedBox(
                    width: screenSize.width * 0.8,
                    child: Center(
                      child: Text(
                        'Sign Up',
                        style: TextStyle(fontSize: screenSize.height * 0.02), // Adjust font size based on screen height
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
