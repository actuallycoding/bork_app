import 'package:bork_app/models/owner_profile.dart';

abstract interface class ProfileRepository {
  Future<OwnerProfile?> getById(String id);

  Future<OwnerProfile> create(OwnerProfile profile);

  Future<OwnerProfile> update(OwnerProfile profile);

  Future<void> delete(String id);
}
