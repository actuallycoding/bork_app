import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/models/signup_step.dart';
import 'package:bork_app/services/asset_service.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:bork_app/utils/validators.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:bork_app/widgets/searchable_dropdown.dart';
import 'package:bork_app/widgets/signup/signup_header.dart';
import 'package:bork_app/widgets/signup/signup_layout.dart';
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
  final _assetService = const AssetService();

  SignupStep _currentStep = SignupStep.pupName;

  List<DropdownOption> _breedOptions = const [];
  String? _selectedBreed;

  bool _isRestoring = true;
  String? _loadError;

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

  // Restore saved answers and load available options.
  Future<void> _restoreDraft() async {
    if (!mounted) return;

    setState(() {
      _isRestoring = true;
      _loadError = null;
    });

    var failureMessage = signupRestoreError;

    try {
      final signupState = context.read<SignupState>();

      await signupState.loadDraft();

      failureMessage = pupBreedLoadError;

      final options = await _assetService.loadJsonList<DropdownOption>(
        dogBreedsAssetPath,
        DropdownOption.fromJson,
      );

      if (options.isEmpty) {
        throw StateError('Breed options are empty.');
      }

      if (!mounted) return;

      final draft = signupState.draft;

      _pupNameController.text = draft.dogName;

      setState(() {
        _breedOptions = options;
        _selectedBreed = options.any(
          (option) => option.value == draft.breed,
        )
            ? draft.breed
            : null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _loadError = failureMessage;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isRestoring = false;
        });
      }
    }
  }

  // Navigate backwards.
  void _goBack() {
    final signupState = context.read<SignupState>();

    if (_isRestoring || signupState.isLoading) return;

    FocusScope.of(context).unfocus();

    final previous = _currentStep.previous;

    if (previous == null) {
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      _currentStep = previous;
    });
  }

  // Validate and save the current answer.
  Future<void> _continue() async {
    final signupState = context.read<SignupState>();

    if (_isRestoring || signupState.isLoading || _loadError != null) {
      return;
    }

    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();

    final step = _currentStep;

    final updatedDraft = switch (step) {
      SignupStep.pupName => signupState.draft.copyWith(
          dogName: _pupNameController.text.trim(),
        ),
      SignupStep.pupBreed => signupState.draft.copyWith(
          breed: _selectedBreed,
        ),
    };

    try {
      await signupState.updateDraft(updatedDraft);

      if (!mounted) return;

      final next = step.next;

      if (next != null) {
        setState(() {
          _currentStep = next;
        });
      } else {
        // Temporary endpoint until more steps are added.
        _showMessage(pupBreedSaved);
      }
    } catch (_) {
      if (!mounted) return;

      _showMessage(signupSaveError);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  // Render the input required by the current step.
  Widget _buildInput({required bool enabled}) {
    return switch (_currentStep) {
      SignupStep.pupName => TextFormField(
          controller: _pupNameController,
          enabled: enabled,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _continue(),
          validator: Validators.dogName,
          decoration: InputDecoration(
            labelText: _currentStep.label,
            hintText: _currentStep.hint,
            prefixIcon: const Icon(Icons.pets_outlined),
          ),
        ),
      SignupStep.pupBreed => SearchableDropdown(
          options: _breedOptions,
          value: _selectedBreed,
          label: _currentStep.label,
          hint: _currentStep.hint,
          searchHint: pupBreedSearchHint,
          prefixIcon: Icons.pets_outlined,
          enabled: enabled,
          validator: (value) {
            return _breedOptions.any(
              (option) => option.value == value,
            )
                ? null
                : pupBreedRequired;
          },
          onChanged: (value) {
            setState(() {
              _selectedBreed = value;
            });
          },
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final signupState = context.watch<SignupState>();

    final isBusy = _isRestoring || signupState.isLoading;
    final loadError = _loadError;

    final imageSize = PomeranianRunCycle.sizeForScreenWidth(
      MediaQuery.sizeOf(context).width,
    );

    return SignupLayout(
      isBusy: isBusy,
      isFirstStep: _currentStep.isFirst,
      onBack: _goBack,
      onContinue: loadError != null ? null : _continue,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SignupHeader(
              stepLabel: _currentStep.stepLabel,
              title: _currentStep.title(signupState.draft.dogName),
              description: _currentStep.description,
              mascotSize: imageSize,
            ),
            if (loadError != null) ...[
              const SizedBox(height: AppDimensions.spacingM),
              Text(
                loadError,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              // TODO: Offer confirmed draft clearing for unrecoverable saved data.
              TextButton(
                onPressed: isBusy ? null : _restoreDraft,
                child: const Text(retryButtonText),
              ),
            ],
            const SizedBox(height: AppDimensions.spacingXL),
            _buildInput(
              enabled: !isBusy && loadError == null,
            ),
          ],
        ),
      ),
    );
  }
}
