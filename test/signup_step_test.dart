import 'package:bork_app/models/signup_step.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sex and sterilisation follow the birthday step', () {
    expect(SignupStep.pupBirthday.stepNumber, 3);
    expect(SignupStep.pupBirthday.stepLabel, 'PUP PROFILE  ·  03');
    expect(SignupStep.pupBirthday.title('Bork'), 'When is Bork’s birthday?');
    expect(SignupStep.pupBirthday.previous, SignupStep.pupBreed);
    expect(SignupStep.pupBirthday.next, SignupStep.pupSex);

    expect(SignupStep.pupSex.stepNumber, 4);
    expect(SignupStep.pupSex.title('Bork'), 'Is Bork a boy or a girl?');
    expect(SignupStep.pupSex.previous, SignupStep.pupBirthday);
    expect(SignupStep.pupSex.next, SignupStep.pupSterilisation);

    expect(SignupStep.pupSterilisation.stepNumber, 5);
    expect(
      SignupStep.pupSterilisation.title('Bork'),
      'Is Bork sterilised?',
    );
    expect(SignupStep.pupSterilisation.previous, SignupStep.pupSex);
    expect(SignupStep.pupSterilisation.next, isNull);
    expect(SignupStep.pupSterilisation.isLast, isTrue);
  });
}
