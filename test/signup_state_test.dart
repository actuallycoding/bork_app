import 'dart:async';

import 'package:bork_app/models/signup_draft.dart';
import 'package:bork_app/services/storage_service.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('rejects overlapping signup operations', () async {
    final loadCompleter = Completer<SignupDraft?>();
    final storage = _TestStorageService(loadCompleter.future);
    final state = SignupState(storage);

    final load = state.loadDraft();
    expect(state.isLoading, isTrue);

    await expectLater(
      state.updateDraft(const SignupDraft(dogName: 'Pudding')),
      throwsA(isA<StateError>()),
    );
    expect(storage.saveCalls, 0);

    loadCompleter.complete(null);
    await load;
    expect(state.isLoading, isFalse);
  });
}

class _TestStorageService extends StorageService {
  _TestStorageService(this.loadResult);

  final Future<SignupDraft?> loadResult;
  int saveCalls = 0;

  @override
  Future<SignupDraft?> loadSignupDraft() => loadResult;

  @override
  Future<void> saveSignupDraft(SignupDraft draft) async {
    saveCalls++;
  }
}
