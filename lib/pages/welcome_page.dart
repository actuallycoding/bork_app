import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/widgets/gradient_button.dart';
import 'package:bork_app/widgets/animated_paw_prints.dart';
import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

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
                  width: screenWidth * 0.5,
                  height: screenHeight * 0.3,
                  child: Image.asset(iconRoundPath),
                ),
                SizedBox(height: screenHeight * 0.03),
                // Title and Paw Print in a Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      welcomeTitle,
                      style: TextStyle(
                        fontSize: screenHeight * 0.03, // Adjust font size based on screen height
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02), // Space between title and paw print
                    AnimatedPawPrint(),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  welcomeDescription,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenHeight * 0.02,
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                // First Button with Gradient
                GradientButton(
                  gradientColors: [ColorPalette.secondary, ColorPalette.primary],
                  onPressed: () {
                    // Add your onPressed code here!
                    print('Log In button pressed');
                  },
                  child: SizedBox(
                    width: screenWidth * 0.8,
                    child: Center(
                      child: Text(
                        'Log In',
                        style: TextStyle(fontSize: screenHeight * 0.02), // Adjust font size based on screen height
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                // Second Button with Gradient
                GradientButton(
                  gradientColors: [ColorPalette.secondary, ColorPalette.tertiary],
                  onPressed: () {
                    // Add your onPressed code here!
                    print('Sign Up button pressed');
                  },
                  child: SizedBox(
                    width: screenWidth * 0.8,
                    child: Center(
                      child: Text(
                        'Sign Up',
                        style: TextStyle(fontSize: screenHeight * 0.02), // Adjust font size based on screen height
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