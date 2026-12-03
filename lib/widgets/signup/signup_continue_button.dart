import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:flutter/material.dart';

class SignupContinueButton extends StatelessWidget {
  const SignupContinueButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child:
            isLoading
                ? const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    SizedBox(width: AppDimensions.spacingS),
                    Text(savingButtonText),
                  ],
                )
                : const Text(continueButtonText),
      ),
    );
  }
}
