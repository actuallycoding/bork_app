import 'package:flutter/material.dart';
import 'loading_indicator.dart';
import '../theme/app_content.dart';
import 'beach_background.dart';
import 'pomeranian_run_cycle.dart';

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
                  PomeranianRunCycle(
                    size: PomeranianRunCycle.sizeForScreenWidth(
                      MediaQuery.sizeOf(context).width,
                    ),
                  ),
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
