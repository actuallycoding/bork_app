import 'package:bork_app/models/signup_step.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pup birthday is the third signup step', () {
    expect(SignupStep.pupBirthday.stepNumber, 3);
    expect(SignupStep.pupBirthday.stepLabel, 'PUP PROFILE  ·  03');
    expect(SignupStep.pupBirthday.title('Bork'), 'When is Bork’s birthday?');
    expect(SignupStep.pupBirthday.previous, SignupStep.pupBreed);
    expect(SignupStep.pupBirthday.next, isNull);
    expect(SignupStep.pupBirthday.isLast, isTrue);
  });
}
