import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> fetchUsers({int count});
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClient client;

  const UserRemoteDataSourceImpl(this.client);

  @override
  Future<List<UserModel>> fetchUsers({int count = 20}) async {
    final url = 'https://randomuser.me/api/?results=$count';
    final json = await client.getJson(count == AppConstants.usersPerFetch
        ? AppConstants.usersEndpoint
        : url);

    final results = json['results'];
    if (results is! List) {
      throw const ApiException(ApiErrorType.parse, 'Missing results array');
    }
    try {
      return results
          .whereType<Map>()
          .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      throw const ApiException(ApiErrorType.parse, 'Could not parse profiles');
    }
  }
}
