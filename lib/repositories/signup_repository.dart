import 'package:bork_app/models/dog_profile.dart';
import 'package:bork_app/models/owner_profile.dart';

abstract interface class SignupRepository {
  Future<void> completeSignup({
    required OwnerProfile owner,
    required DogProfile dog,
  });
}
