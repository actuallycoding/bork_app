import 'package:bork_app/theme/app_content.dart';

enum SignupStep {
  pupName(
    description: pupNameDescription,
    label: pupNameLabel,
    hint: pupNameHint,
  ),
  pupBreed(
    description: pupBreedDescription,
    label: pupBreedLabel,
    hint: pupBreedHint,
  ),
  pupBirthday(
    description: pupBirthdayDescription,
    label: pupBirthdayLabel,
    hint: pupBirthdayHint,
  ),
  pupSex(
    description: pupSexDescription,
    label: pupSexLabel,
    hint: selectionHint,
  ),
  pupSterilisation(
    description: pupSterilisationDescription,
    label: pupSterilisationLabel,
    hint: selectionHint,
  );

  const SignupStep({
    required this.description,
    required this.label,
    required this.hint,
  });

  final String description;
  final String label;
  final String hint;

  String title(String dogName) {
    return switch (this) {
      SignupStep.pupName => pupNameTitle,
      SignupStep.pupBreed => pupBreedTitle(dogName),
      SignupStep.pupBirthday => pupBirthdayTitle(dogName),
      SignupStep.pupSex => pupSexTitle(dogName),
      SignupStep.pupSterilisation => pupSterilisationTitle(dogName),
    };
  }

  String get stepLabel => pupProfileStepLabel(stepNumber);

  int get stepNumber => index + 1;

  bool get isFirst => index == 0;

  bool get isLast => index == values.length - 1;

  SignupStep? get next => isLast ? null : values[index + 1];

  SignupStep? get previous => isFirst ? null : values[index - 1];
}
