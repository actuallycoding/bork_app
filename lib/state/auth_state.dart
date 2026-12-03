import 'package:bork_app/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';

class AuthState extends ChangeNotifier {
  AuthState(this._repository);

  final AuthRepository _repository;
  String? _userId;
  bool _isLoading = false;
  Object? _error;

  String? get userId => _userId;
  bool get isAuthenticated => _userId != null;
  bool get isLoading => _isLoading;
  Object? get error => _error;

  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    await _run(() async {
      await _repository.signUp(email: email, password: password);
      _userId = _repository.currentUserId;
    });
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _run(() async {
      await _repository.signIn(email: email, password: password);
      _userId = _repository.currentUserId;
    });
  }

  Future<void> signOut() async {
    await _run(() async {
      await _repository.signOut();
      _userId = null;
    });
  }

  Future<void> _run(Future<void> Function() action) async {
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
