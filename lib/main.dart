import 'package:bork_app/app_state.dart';
import 'package:bork_app/pages/onboarding_page.dart';
import 'package:bork_app/pages/welcome_page.dart';
import 'package:bork_app/services/storage_service.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:bork_app/theme/app_theme.dart';
import 'package:bork_app/widgets/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (_) => SignupState(StorageService()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _firstLaunchFuture = AppState().isFirstLaunch();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bork',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: FutureBuilder<bool>(
        future: _firstLaunchFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingScreen();
          }

          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(child: Text('An error occurred')),
            );
          }

          if (snapshot.data == true) {
            return const OnboardingPage();
          }

          return const WelcomePage();
        },
      ),
    );
  }
}
