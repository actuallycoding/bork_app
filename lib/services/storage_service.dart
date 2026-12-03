import 'dart:convert';

import 'package:bork_app/models/signup_draft.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _signupDraftKey = 'signupDraft';

  Future<SignupDraft?> loadSignupDraft() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_signupDraftKey);
    if (value == null) return null;

    final decoded = jsonDecode(value);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Saved signup draft is not a JSON object.');
    }

    return SignupDraft.fromJson(decoded);
  }

  Future<void> saveSignupDraft(SignupDraft draft) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _signupDraftKey,
      jsonEncode(draft.toJson()),
    );
    if (!saved) {
      throw StateError('Could not save the signup draft.');
    }
  }

  Future<void> clearSignupDraft() async {
    final preferences = await SharedPreferences.getInstance();
    final removed = await preferences.remove(_signupDraftKey);
    if (!removed && preferences.containsKey(_signupDraftKey)) {
      throw StateError('Could not clear the signup draft.');
    }
  }
}
