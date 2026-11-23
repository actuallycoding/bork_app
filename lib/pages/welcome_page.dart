import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/widgets/animated_paw_prints.dart';
import 'package:bork_app/widgets/beach_background.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:bork_app/widgets/trendy_button.dart';
import 'package:bork_app/pages/signup_page.dart';

class WelcomePage extends StatelessWidget {
  static final Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PomeranianRunCycle(
                    size: PomeranianRunCycle.sizeForScreenWidth(
                      screenSize.width,
                    ),
                  ),
                  SizedBox(height: screenSize.height * 0.03),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        welcomeTitle,
                        style: TextStyle(
                          fontSize: screenSize.height * 0.03,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: screenSize.width * 0.02),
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
                  TrendyButton(
                    text: 'Log In',
                    onPressed: () => logger.i('Log In button pressed'),
                    isPrimary: true,
                  ),
                  SizedBox(height: screenSize.height * 0.02),
                  TrendyButton(
                    text: 'Sign Up',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    isPrimary: false,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
