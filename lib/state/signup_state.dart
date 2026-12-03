import 'package:bork_app/models/signup_draft.dart';
import 'package:bork_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';

class SignupState extends ChangeNotifier {
  SignupState(this._storageService);

  final StorageService _storageService;
  SignupDraft _draft = const SignupDraft();
  bool _isLoading = false;
  Object? _error;

  SignupDraft get draft => _draft;
  bool get isLoading => _isLoading;
  Object? get error => _error;

  Future<void> loadDraft() async {
    await _run(() async {
      _draft = await _storageService.loadSignupDraft() ?? const SignupDraft();
    });
  }

  Future<void> updateDraft(SignupDraft draft) async {
    await _run(() async {
      await _storageService.saveSignupDraft(draft);
      _draft = draft;
    });
  }

  Future<void> clearDraft() async {
    await _run(() async {
      await _storageService.clearSignupDraft();
      _draft = const SignupDraft();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_isLoading) {
      throw StateError('A signup operation is already in progress.');
    }

    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
    } catch (error) {
      _error = error;
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
