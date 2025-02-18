import 'package:bork_app/theme/color_palette.dart';
import 'package:flutter/material.dart';
import '../widgets/circular_button.dart'; // Import the CircularButton class

class OnboardingScreen extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final bool isLastPage;
  final int currentPage;
  final int totalPages;
  final VoidCallback? onLastPageNext;
  final VoidCallback? onNavigateToWelcome;
  final PageController pageController;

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
              SizedBox(
                width: screenWidth *
                    0.5, // Adjust width as a percentage of screen width
                height: screenHeight *
                    0.3, // Adjust height as a percentage of screen height
                child: Image.asset(image),
              ),
              SizedBox(
                  height: screenHeight *
                      0.03), // Adjust spacing based on screen height
              Text(
                title,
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
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenHeight *
                      0.02, // Adjust font size based on screen height
                ),
              ),
              SizedBox(
                  height: screenHeight *
                      0.03), // Adjust spacing based on screen height
              Row(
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
              ),
              SizedBox(
                  height: screenHeight *
                      0.05), // Adjust spacing based on screen height
              CircularButton(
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
              ),
            ],
          ),
        ),
        Positioned(
          top: screenHeight *
              0.05, // Adjust the top position based on screen height
          right: screenWidth *
              0.05, // Adjust the right position based on screen width
          child: GestureDetector(
            onTap: onNavigateToWelcome,
            child: Row(
              children: [
                Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: screenHeight *
                        0.02, // Adjust font size based on screen height
                    fontWeight: FontWeight.bold,
                    color: ColorPalette.textPrimary,
                  ),
                ),
                SizedBox(
                    width: screenWidth *
                        0.01), // Adjust space between text and arrows
                Icon(
                  Icons.double_arrow,
                  size: screenHeight *
                      0.02, // Adjust icon size based on screen height
                  color: ColorPalette.textPrimary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
