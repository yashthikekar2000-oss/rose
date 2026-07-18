import 'package:get_it/get_it.dart';

import '../../features/home/data/datasources/user_remote_ds.dart';
import '../../features/home/data/repositories/user_repository_impl.dart';
import '../../features/home/domain/repositories/user_repository.dart';
import '../../features/home/domain/usecases/get_users.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
import '../network/api_client.dart';

final GetIt sl = GetIt.instance;

/// Wires the object graph. Call once in [main] before running the app.
void configureDependencies() {
  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // Data
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl<UserRemoteDataSource>()),
  );

  // Domain
  sl.registerLazySingleton<GetUsers>(() => GetUsers(sl<UserRepository>()));

  // Presentation
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl<GetUsers>()));
}
