import 'package:bork_app/pages/welcome_page.dart';
import 'package:bork_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:bork_app/pages/onboarding_page.dart';
import 'package:bork_app/app_state.dart';
import 'package:bork_app/widgets/loading_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    return MaterialApp(
      title: 'Flutter App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: FutureBuilder<bool>(
        future: appState.isFirstLaunch(), // Check if it's the first launch
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Display loading indicator while waiting for the future to complete
            return LoadingScreen();
          }

          if (snapshot.hasError) {
            return Scaffold(
              body: Center(child: Text('An error occurred')),
            );
          }

          // If it's the first launch, show the OnboardingPage
          if (snapshot.data == true) {
            return OnboardingPage();
          }
          // If it's not the first launch, show the WelcomePage
          // If it's not the first launch, navigate to the HomePage
          return WelcomePage();
        },
      ),
    );
  }
}