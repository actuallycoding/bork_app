import 'package:shared_preferences/shared_preferences.dart';

class AppState {
  Future<bool> isFirstLaunch() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool('onboardingComplete') != true;
  }

  Future<void> markOnboardingComplete() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool('onboardingComplete', true);
    if (!saved) {
      throw StateError('Could not save onboarding completion.');
    }
  }
}
