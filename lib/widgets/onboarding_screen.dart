import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';
import '../widgets/circular_button.dart'; // Import the CircularButton class

// A screen widget for onboarding with multiple pages
class OnboardingScreen extends StatelessWidget {
  final String image; // Image path for the onboarding screen
  final String title; // Title text
  final String description; // Description text
  final bool isLastPage; // Indicates if this is the last page
  final int currentPage; // Current page index
  final int totalPages; // Total number of pages
  final VoidCallback? onLastPageNext; // Callback for the last page next button
  final VoidCallback?
      onNavigateToWelcome; // Callback to navigate to the welcome screen
  final PageController pageController; // Controller for page navigation

  OnboardingScreen({
    required this.image,
    required this.title,
    required this.description,
    this.isLastPage = false,
    required this.currentPage,
    required this.totalPages,
    this.onLastPageNext,
    this.onNavigateToWelcome,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildImage(screenWidth, screenHeight),
              SizedBox(height: screenHeight * 0.03),
              _buildTitle(screenHeight),
              SizedBox(height: screenHeight * 0.02),
              _buildDescription(screenHeight),
              SizedBox(height: screenHeight * 0.03),
              _buildPageIndicators(),
              SizedBox(height: screenHeight * 0.05),
              _buildNavigationButton(),
            ],
          ),
        ),
        _buildSkipButton(context, screenWidth, screenHeight),
      ],
    );
  }

  // Builds the image widget
  Widget _buildImage(double screenWidth, double screenHeight) {
    return SizedBox(
      width: screenWidth * 0.5,
      height: screenHeight * 0.3,
      child: Image.asset(image),
    );
  }

  // Builds the title widget
  Widget _buildTitle(double screenHeight) {
    return Text(
      title,
      style: TextStyle(
        fontSize: screenHeight * 0.03,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Builds the description widget
  Widget _buildDescription(double screenHeight) {
    return Text(
      description,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: screenHeight * 0.02,
      ),
    );
  }

  // Builds the page indicators
  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 5.0),
          height: 10.0,
          width: currentPage == index ? 20.0 : 10.0,
          decoration: BoxDecoration(
            color: currentPage == index
                ? ColorPalette.lightAccent
                : ColorPalette.accent,
            borderRadius: BorderRadius.circular(5.0),
          ),
        );
      }),
    );
  }

  // Builds the navigation button
  Widget _buildNavigationButton() {
    return CircularButton(
      onPressed: isLastPage
          ? () {
              if (onLastPageNext != null) {
                onLastPageNext!();
              }
              if (onNavigateToWelcome != null) {
                onNavigateToWelcome!();
              }
            }
          : () {
              pageController.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            },
      icon: Icons.arrow_forward,
    );
  }

  // Builds the skip button
  Widget _buildSkipButton(
    BuildContext context,
    double screenWidth,
    double screenHeight,
  ) {
    return Positioned(
      top: screenHeight * 0.05,
      right: screenWidth * 0.05,
      child: GestureDetector(
        onTap: onNavigateToWelcome,
        child: Row(
          children: [
            Text(
              'Skip',
              style: TextStyle(
                fontSize: screenHeight * 0.02,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            SizedBox(width: screenWidth * 0.01),
            Icon(
              Icons.double_arrow,
              size: screenHeight * 0.02,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ],
        ),
      ),
    );
  }
}
