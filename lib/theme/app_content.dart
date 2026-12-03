// Onboarding screen content
const String onboardingTitle = 'Welcome to Bork!';
const String onboardingDescription =
    'With our easy-to-use app, you can browse profiles, send messages, and arrange meetups with other dog owners in your area.';
const String onboardingTitle2 = 'Create your dog’s profile.';
const String onboardingDescription2 =
    'Include information about your dog’s breed, size, temperament, energy level, and play style.';
const String onboardingTitle3 = 'Start swiping!';
const String onboardingDescription3 =
    'Once you’ve created your dog’s profile, you can start swiping through potential matches.';
const String onboardingSaveError =
    'Unable to save onboarding progress. Please try again.';

// Welcome screen content
const String welcomeTitle = 'Get started today!';
const String welcomeDescription =
    'Bork is the app for finding dog playdates and companionship. ';
const String loginButtonText = 'Log In';
const String signUpButtonText = 'Sign Up';

// Signup – Pup profile
String pupProfileStepLabel(int step) =>
    'PUP PROFILE  ·  ${step.toString().padLeft(2, '0')}';

// Pup name
const String pupNameTitle = 'What’s your pup’s name?';

const String pupNameDescription =
    'Every great playdate starts with an introduction.';

const String pupNameLabel = 'Pup’s name';
const String pupNameHint = 'e.g. Bork';

// Pup breed
String pupBreedTitle(String name) => 'What breed is $name?';

const String pupBreedDescription = 'Purebred, mixed or a little mystery?';

const String pupBreedLabel = 'Breed';
const String pupBreedHint = 'Select a breed';
const String pupBreedSearchHint = 'Search breeds...';
const String pupBreedRequired = 'Please select a breed.';
const String pupBreedLoadError = 'Unable to load dog breeds. Please try again.';

// Pup birthday
String pupBirthdayTitle(String name) => 'When is $name’s birthday?';

const String pupBirthdayDescription =
    'An estimated birthday is perfectly fine if you’re unsure!';

const String pupBirthdayLabel = 'Birthday';
const String pupBirthdayHint = 'Select a birthday';

const String pupBirthdayRequired = 'Please select a birthday.';

const String pupBirthdayFutureError = 'Birthday cannot be in the future.';

// Pup sex
String pupSexTitle(String name) => 'Is $name a boy or a girl?';

const String pupSexDescription = 'Tell us a little more about your pup.';

const String pupSexLabel = 'Sex';

const String pupMaleLabel = 'Boy';
const String pupFemaleLabel = 'Girl';

// Pup sterilisation
String pupSterilisationTitle(String name) => 'Is $name sterilised?';

const String pupSterilisationDescription =
    'This helps us find suitable playmates.';

const String pupSterilisationLabel = 'Sterilisation status';

// Common choices
const String yesLabel = 'Yes';
const String noLabel = 'No';

// Common actions
const String continueButtonText = 'Continue';
const String savingButtonText = 'Please wait...';
const String retryButtonText = 'Retry';

// Signup messages
const String signupRestoreError = 'Unable to restore your signup progress.';

const String signupSaveError =
    'Unable to save your progress. Please try again.';
const String pupProfileSaved = 'Pup profile saved successfully!';

// Common age formatting
String formatAge({
  required int years,
  required int months,
  required int days,
}) {
  final parts = <String>[];

  if (years > 0) {
    parts.add(_formatAgeUnit(years, 'year'));
  }

  if (months > 0) {
    parts.add(_formatAgeUnit(months, 'month'));
  }

  if (parts.isEmpty) {
    final weeks = days ~/ 7;

    if (weeks > 0) {
      parts.add(_formatAgeUnit(weeks, 'week'));
    } else if (days > 0) {
      parts.add(_formatAgeUnit(days, 'day'));
    } else {
      return 'Born today';
    }
  }

  return '${parts.join(' ')} old';
}

String _formatAgeUnit(int value, String unit) =>
    '$value $unit${value == 1 ? '' : 's'}';

// Common selection content
const String selectionHint = 'Select an option';
const String selectionRequired = 'Please select an option.';
const String dropdownSearchHint = 'Search...';
const String dropdownNoResults = 'No matching results';

// Image paths
const String iconRoundPath = 'assets/images/icon_round.png';
const String logoPath = 'assets/images/bork-logo.png';

// Data paths
const String dogBreedsAssetPath = 'assets/data/dog_breeds.json';
