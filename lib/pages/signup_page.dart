import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:bork_app/models/signup_step.dart';
import 'package:bork_app/services/asset_service.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:bork_app/utils/date_utils.dart';
import 'package:bork_app/utils/validators.dart';
import 'package:bork_app/widgets/pomeranian_run_cycle.dart';
import 'package:bork_app/widgets/searchable_dropdown.dart';
import 'package:bork_app/widgets/single_choice_field.dart';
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
  DateTime? _selectedBirthday;
  String? _selectedSex;
  bool? _selectedSterilisation;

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
        _selectedBirthday = draft.birthDate;
        _selectedSex = draft.sex;
        _selectedSterilisation = draft.isSterilised;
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
      SignupStep.pupBirthday => signupState.draft.copyWith(
          birthDate: _selectedBirthday,
        ),
      SignupStep.pupSex => signupState.draft.copyWith(
          sex: _selectedSex,
        ),
      SignupStep.pupSterilisation => signupState.draft.copyWith(
          isSterilised: _selectedSterilisation,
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
        _showMessage(pupProfileSaved);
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

  Widget _buildBirthdayInput({required bool enabled}) {
    return FormField<DateTime>(
      initialValue: _selectedBirthday,
      enabled: enabled,
      validator: Validators.pupBirthday,
      builder: (field) {
        final date = field.value;

        return InkWell(
          onTap: !enabled
              ? null
              : () async {
                  final now = DateTime.now();
                  final today = DateTime(now.year, now.month, now.day);
                  final firstDate = DateTime(1900);
                  final savedDate = date == null
                      ? today
                      : DateTime(date.year, date.month, date.day);
                  final initialDate =
                      savedDate.isBefore(firstDate) || savedDate.isAfter(today)
                          ? today
                          : savedDate;

                  final selectedDate = await showDatePicker(
                    context: context,
                    initialDate: initialDate,
                    firstDate: firstDate,
                    lastDate: today,
                  );

                  if (selectedDate == null || !mounted || !field.mounted) {
                    return;
                  }

                  field.didChange(selectedDate);
                  setState(() {
                    _selectedBirthday = selectedDate;
                  });
                },
          child: InputDecorator(
            isEmpty: date == null,
            decoration: InputDecoration(
              labelText: _currentStep.label,
              floatingLabelBehavior: FloatingLabelBehavior.always,
              prefixIcon: const Icon(Icons.cake_outlined),
              suffixIcon: const Icon(Icons.calendar_today_outlined),
              errorText: field.errorText,
              enabled: enabled,
            ),
            child: Text(
              date == null
                  ? _currentStep.hint
                  : MaterialLocalizations.of(context).formatShortDate(date),
              style: date == null
                  ? Theme.of(context).textTheme.bodyMedium
                  : Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }

  Widget _buildAgePreview() {
    final birthday = _selectedBirthday;

    if (birthday == null || Validators.pupBirthday(birthday) != null) {
      return const SizedBox.shrink();
    }

    final age = AppDateUtils.calculateAge(birthday);

    return Padding(
      padding: const EdgeInsets.only(
        top: AppDimensions.spacingM,
      ),
      child: Text(
        formatAge(
          years: age.years,
          months: age.months,
          days: age.days,
        ),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Widget _buildSexInput({required bool enabled}) {
    return Semantics(
      label: _currentStep.label,
      hint: _currentStep.hint,
      child: SingleChoiceField<String>(
        options: const [
          ChoiceOption(
            value: 'male',
            label: pupMaleLabel,
            icon: Icons.male,
          ),
          ChoiceOption(
            value: 'female',
            label: pupFemaleLabel,
            icon: Icons.female,
          ),
        ],
        value: _selectedSex,
        validator: Validators.pupSex,
        enabled: enabled,
        onChanged: (value) {
          setState(() {
            _selectedSex = value;
          });
        },
      ),
    );
  }

  Widget _buildSterilisationInput({required bool enabled}) {
    return Semantics(
      label: _currentStep.label,
      hint: _currentStep.hint,
      child: SingleChoiceField<bool>(
        options: const [
          ChoiceOption(
            value: true,
            label: yesLabel,
          ),
          ChoiceOption(
            value: false,
            label: noLabel,
          ),
        ],
        value: _selectedSterilisation,
        validator: Validators.pupSterilisation,
        enabled: enabled,
        onChanged: (value) {
          setState(() {
            _selectedSterilisation = value;
          });
        },
      ),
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
      SignupStep.pupBirthday => _buildBirthdayInput(enabled: enabled),
      SignupStep.pupSex => _buildSexInput(enabled: enabled),
      SignupStep.pupSterilisation => _buildSterilisationInput(enabled: enabled),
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
            if (_currentStep == SignupStep.pupBirthday) _buildAgePreview(),
          ],
        ),
      ),
    );
  }
}
