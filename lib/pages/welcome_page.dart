import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/widgets/animated_paw_prints.dart';
import 'package:bork_app/widgets/beach_background.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'signup_page.dart';

class WelcomePage extends StatelessWidget {
  static final Logger logger = Logger();

  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.spacingL),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppDimensions.formMaxWidth,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PomeranianRunCycle(
                      size: PomeranianRunCycle.sizeForScreenWidth(
                        MediaQuery.sizeOf(context).width,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingXL),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            welcomeTitle,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacingS),
                        AnimatedPawPrint(),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacingM),
                    Text(
                      welcomeDescription,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: AppDimensions.spacingXL),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => logger.i('Log In button pressed'),
                        child: const Text(loginButtonText),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingM),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const SignupPage(),
                            ),
                          );
                        },
                        child: const Text(signUpButtonText),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
