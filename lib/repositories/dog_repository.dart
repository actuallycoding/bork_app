import 'package:bork_app/models/dog_profile.dart';

abstract interface class DogRepository {
  Future<DogProfile> create(DogProfile dog);

  Future<DogProfile?> getById(String id);

  Future<List<DogProfile>> listForOwner(String ownerId);

  Future<DogProfile> update(DogProfile dog);

  Future<void> delete(String id);
}
