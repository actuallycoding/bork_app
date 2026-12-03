import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/theme/color_palette.dart';
import 'package:bork_app/widgets/circular_button.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
    super.key,
    required this.title,
    required this.description,
    this.isLastPage = false,
    required this.currentPage,
    required this.totalPages,
    required this.onNavigateToWelcome,
    required this.pageController,
  });

  final String title;
  final String description;
  final bool isLastPage;
  final int currentPage;
  final int totalPages;
  final VoidCallback onNavigateToWelcome;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        Center(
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
                    size: PomeranianRunCycle.sizeForScreenWidth(screenWidth),
                  ),
                  const SizedBox(height: AppDimensions.spacingXL),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppDimensions.spacingXL),
                  _buildPageIndicators(),
                  const SizedBox(height: AppDimensions.spacingXXL),
                  _buildNavigationButton(),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.paddingOf(context).top + AppDimensions.spacingS,
          right: AppDimensions.spacingL,
          child: TextButton.icon(
            onPressed: onNavigateToWelcome,
            icon: const Icon(Icons.double_arrow),
            label: const Text(skipButtonText),
          ),
        ),
      ],
    );
  }

  Widget _buildPageIndicators() {
    return Semantics(
      label: 'Page ${currentPage + 1} of $totalPages',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalPages, (index) {
          return ExcludeSemantics(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingXS,
              ),
              height: AppDimensions.spacingS,
              width: currentPage == index
                  ? AppDimensions.spacingL + AppDimensions.spacingS
                  : AppDimensions.spacingS,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? ColorPalette.lightAccent
                    : ColorPalette.accent,
                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildNavigationButton() {
    return CircularButton(
      onPressed: isLastPage
          ? onNavigateToWelcome
          : () {
              pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            },
      icon: Icons.arrow_forward,
    );
  }
}
