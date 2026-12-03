import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:flutter/material.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({
    super.key,
    required this.stepLabel,
    required this.title,
    required this.description,
    required this.mascotSize,
  });

  final String stepLabel;
  final String title;
  final String description;
  final double mascotSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Center(child: PomeranianRunCycle(size: mascotSize)),
        const SizedBox(height: AppDimensions.spacingM),
        Text(
          stepLabel,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.primary,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingM),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppDimensions.spacingS),
        Text(
          description,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge,
        ),
      ],
    );
  }
}
