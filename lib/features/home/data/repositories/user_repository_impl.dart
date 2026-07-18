import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_ds.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remote;

  const UserRepositoryImpl(this.remote);

  @override
  Future<List<User>> getUsers({int count = 20}) async {
    final models = await remote.fetchUsers(count: count);
    // Map with index so derived values (distance, online, profession…) are stable.
    return [
      for (var i = 0; i < models.length; i++) models[i].toEntity(i),
    ];
  }
}
