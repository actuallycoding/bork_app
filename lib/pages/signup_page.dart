import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:bork_app/utils/validators.dart';
import 'package:bork_app/widgets/beach_background.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _pupNameController = TextEditingController();
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _restoreDraft();
    });
  }

  @override
  void dispose() {
    _pupNameController.dispose();
    super.dispose();
  }

  Future<void> _restoreDraft() async {
    try {
      final signupState = context.read<SignupState>();
      await signupState.loadDraft();
      if (!mounted) return;
      _pupNameController.text = signupState.draft.dogName;
      setState(() {
        _loadFailed = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadFailed = true;
      });
    }
  }

  Future<void> _savePupName() async {
    final signupState = context.read<SignupState>();
    if (signupState.isLoading || _loadFailed) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    try {
      await signupState.updateDraft(
        signupState.draft.copyWith(
          dogName: _pupNameController.text.trim(),
        ),
      );
      if (!mounted) return;
      _showMessage(pupNameSuccess(_pupNameController.text.trim()));
    } catch (_) {
      if (!mounted) return;
      _showMessage(signupSaveError);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final signupState = context.watch<SignupState>();
    final isBusy = signupState.isLoading;
    final loadFailed = _loadFailed;
    final imageSize = PomeranianRunCycle.sizeForScreenWidth(
      MediaQuery.sizeOf(context).width,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BeachBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Back',
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: AppDimensions.formMaxWidth,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                AppDimensions.spacingXL,
                                AppDimensions.spacingL + AppDimensions.spacingS,
                                AppDimensions.spacingXL,
                                AppDimensions.spacingXXL,
                              ),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Center(
                                      child: PomeranianRunCycle(
                                        size: imageSize,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: AppDimensions.spacingM,
                                    ),
                                    Text(
                                      pupNameStepLabel,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            letterSpacing: 1.4,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                    const SizedBox(
                                      height: AppDimensions.spacingM,
                                    ),
                                    Text(
                                      pupNameTitle,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                    const SizedBox(
                                      height: AppDimensions.spacingS,
                                    ),
                                    Text(
                                      pupNameDescription,
                                      textAlign: TextAlign.center,
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                    if (loadFailed) ...[
                                      const SizedBox(
                                        height: AppDimensions.spacingM,
                                      ),
                                      Text(
                                        signupRestoreError,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .error,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed:
                                            isBusy ? null : _restoreDraft,
                                        child: const Text(retryButtonText),
                                      ),
                                    ],
                                    const SizedBox(
                                      height: AppDimensions.spacingXL,
                                    ),
                                    TextFormField(
                                      controller: _pupNameController,
                                      enabled: !isBusy && !loadFailed,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      textInputAction: TextInputAction.done,
                                      onFieldSubmitted: (_) => _savePupName(),
                                      validator: Validators.dogName,
                                      decoration: const InputDecoration(
                                        labelText: pupNameLabel,
                                        hintText: pupNameHint,
                                        prefixIcon: Icon(Icons.pets_outlined),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
                    child: SizedBox(
                      width: double.infinity,
                      height: AppDimensions.buttonHeight,
                      child: ElevatedButton(
                        onPressed: isBusy || loadFailed ? null : _savePupName,
                        child: const Text(continueButtonText),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
