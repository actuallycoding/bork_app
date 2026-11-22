import 'package:flutter/material.dart';
import 'loading_indicator.dart';
import '../theme/app_content.dart';
import 'beach_background.dart';

// A screen widget that displays a loading indicator
class LoadingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(iconRoundPath), // Display the round icon
                  Image.asset(logoPath), // Display the logo
                ],
              ),
            ),
            Center(
              child: LoadingIndicator(), // Display the loading indicator
            ),
          ],
        ),
      ),
    );
  }
}
