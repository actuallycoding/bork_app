import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/widgets/beach_background.dart';
import 'package:flutter/material.dart';

import 'signup_continue_button.dart';

class SignupLayout extends StatelessWidget {
  const SignupLayout({
    super.key,
    required this.isBusy,
    required this.onBack,
    required this.onContinue,
    required this.child,
    this.isFirstStep = true,
  });

  final bool isBusy;
  final bool isFirstStep;
  final VoidCallback onBack;
  final VoidCallback? onContinue;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: !isBusy && isFirstStep,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !isBusy && !isFirstStep) {
          onBack();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BeachBackground(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: isBusy ? null : onBack,
                    tooltip:
                        MaterialLocalizations.of(context).backButtonTooltip,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: AppDimensions.formMaxWidth,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  AppDimensions.spacingXL,
                                  AppDimensions.spacingL +
                                      AppDimensions.spacingS,
                                  AppDimensions.spacingXL,
                                  AppDimensions.spacingXXL,
                                ),
                                child: child,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.spacingXL,
                    AppDimensions.spacingS,
                    AppDimensions.spacingXL,
                    AppDimensions.spacingL + AppDimensions.spacingS,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppDimensions.buttonMaxWidth,
                      ),
                      child: SignupContinueButton(
                        isLoading: isBusy,
                        onPressed: onContinue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
