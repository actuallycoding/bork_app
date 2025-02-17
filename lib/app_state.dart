import 'package:shared_preferences/shared_preferences.dart';

class AppState {
  // Load the onboarding status
  Future<bool> isFirstLaunch() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Check if 'onboardingComplete' key exists in SharedPreferences
    bool? isCompleted = prefs.getBool('onboardingComplete');
    
    // If it's null, that means it's the first launch (because onboardingComplete is not set)
    if (isCompleted == null) {
      return true; // First launch
    }
    
    return false; // Not the first launch
  }

  // Mark onboarding as completed
  Future<void> markOnboardingComplete() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('onboardingComplete', true);
  }
}
