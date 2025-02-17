import 'package:bork_app/theme/app_content.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image
            SizedBox(
              width: screenWidth *
                  0.5, // Adjust width as a percentage of screen width
              height: screenHeight *
                  0.3, // Adjust height as a percentage of screen height
              child: Image.asset(iconRoundPath),
            ),
            SizedBox(
                height: screenHeight *
                    0.03), // Adjust spacing based on screen height
            Text(
              welcomeTitle,
              style: TextStyle(
                fontSize: screenHeight *
                    0.03, // Adjust font size based on screen height
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
                height: screenHeight *
                    0.02), // Adjust spacing based on screen height
            Text(
              welcomeDescription,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenHeight *
                    0.02, // Adjust font size based on screen height
              ),
            ),
            SizedBox(
                height: screenHeight *
                    0.03), // Adjust spacing based on screen height
            // First Button
            ElevatedButton(
              onPressed: () {
                // Add your onPressed code here!
              },
              child: SizedBox(
                width: screenWidth *
                    0.8, // Adjust width as a percentage of screen width
                child: Center(
                  child: Text(
                    loginButtonText,
                    style: TextStyle(
                        fontSize: screenHeight *
                            0.02), // Adjust font size based on screen height
                  ),
                ),
              ),
            ),
            SizedBox(
                height: screenHeight *
                    0.02), // Adjust spacing based on screen height
            // Second Button
            ElevatedButton(
              onPressed: () {
                // Add your onPressed code here!
              },
              child: SizedBox(
                width: screenWidth *
                    0.8, // Adjust width as a percentage of screen width
                child: Center(
                  child: Text(
                    signUpButtonText,
                    style: TextStyle(
                        fontSize: screenHeight *
                            0.02), // Adjust font size based on screen height
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
