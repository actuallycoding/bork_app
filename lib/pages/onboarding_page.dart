import 'package:bork_app/theme/app_content.dart';
import 'package:flutter/material.dart';
import '../app_state.dart'; // Import the AppState class
import '../widgets/onboarding_screen.dart'; // Import the OnboardingScreen class
import 'package:bork_app/pages/welcome_page.dart'; // Import the WelcomePage class
import 'package:bork_app/widgets/beach_background.dart';

class OnboardingPage extends StatefulWidget {
  @override
  OnboardingPageState createState() => OnboardingPageState();
}

class OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _navigateToWelcome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => WelcomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<OnboardingScreen> onboardingScreens = [
      OnboardingScreen(
        image: iconRoundPath,
        title: onboardingTitle,
        description: onboardingDescription,
        currentPage: _currentPage,
        totalPages: 3,
        onNavigateToWelcome: _navigateToWelcome, // Ensure this is passed
        pageController: _pageController,
      ),
      OnboardingScreen(
        image: iconRoundPath,
        title: onboardingTitle2,
        description: onboardingDescription2,
        currentPage: _currentPage,
        totalPages: 3,
        onNavigateToWelcome: _navigateToWelcome, // Ensure this is passed
        pageController: _pageController,
      ),
      OnboardingScreen(
        image: iconRoundPath,
        title: onboardingTitle3,
        description: onboardingDescription3,
        isLastPage: true,
        currentPage: _currentPage,
        totalPages: 3,
        onLastPageNext: () async {
          await AppState().markOnboardingComplete();
        },
        onNavigateToWelcome: _navigateToWelcome,
        pageController: _pageController,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: onboardingScreens,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
