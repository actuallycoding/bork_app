import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/widgets/beach_background.dart';
import 'package:flutter/material.dart';

import '../app_state.dart';
import '../widgets/onboarding_screen.dart';
import 'welcome_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _totalPages = 3;

  final PageController _pageController = PageController();
  int _currentPage = 0;

  Future<void> _navigateToWelcome() async {
    try {
      await AppState().markOnboardingComplete();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(onboardingSaveError),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (context) => const WelcomePage()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onboardingScreens = [
      OnboardingScreen(
        title: onboardingTitle,
        description: onboardingDescription,
        currentPage: _currentPage,
        totalPages: _totalPages,
        onNavigateToWelcome: _navigateToWelcome,
        pageController: _pageController,
      ),
      OnboardingScreen(
        title: onboardingTitle2,
        description: onboardingDescription2,
        currentPage: _currentPage,
        totalPages: _totalPages,
        onNavigateToWelcome: _navigateToWelcome,
        pageController: _pageController,
      ),
      OnboardingScreen(
        title: onboardingTitle3,
        description: onboardingDescription3,
        isLastPage: true,
        currentPage: _currentPage,
        totalPages: _totalPages,
        onNavigateToWelcome: _navigateToWelcome,
        pageController: _pageController,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  children: onboardingScreens,
                ),
              ),
              const SizedBox(height: AppDimensions.spacingL),
            ],
          ),
        ),
      ),
    );
  }
}
