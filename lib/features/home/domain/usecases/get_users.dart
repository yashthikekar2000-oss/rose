import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Single-responsibility use case: load the swipe deck.
class GetUsers {
  final UserRepository repository;

  const GetUsers(this.repository);

  Future<List<User>> call({int count = 20}) => repository.getUsers(count: count);
}
