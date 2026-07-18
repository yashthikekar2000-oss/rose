import '../entities/user.dart';

abstract class UserRepository {
  /// Fetches [count] profiles from the API. Throws [ApiException] on failure.
  Future<List<User>> getUsers({int count = 20});
}
