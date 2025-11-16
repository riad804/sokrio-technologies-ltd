// lib/core/di/injector.dart
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/utils/connectivity_service.dart';
import '../../features/users/data/datasources/drift/app_database.dart';
import '../../features/users/data/datasources/user_remote_data_source.dart';
import '../../features/users/data/datasources/user_local_data_source.dart';
import '../../features/users/data/repositories/user_repository_impl.dart';
import '../../features/users/domain/repositories/user_repository.dart';
import '../../features/users/domain/usecases/get_users.dart';
import '../../features/users/domain/usecases/search_local_users.dart';
import '../../features/users/domain/usecases/get_user_detail.dart';
import '../../features/users/domain/usecases/refresh_users.dart';

final sl = GetIt.instance;

Future<void> initInjector() async {
  // Core
  sl.registerLazySingleton(() => ConnectivityService());
  sl.registerLazySingleton<Dio>(() => buildDioClient());
  final db = AppDatabase(); // Drift
  sl.registerLazySingleton<AppDatabase>(() => db);

  // Data sources
  sl.registerLazySingleton<UserRemoteDataSource>(
        () => UserRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<UserLocalDataSource>(
        () => UserLocalDataSourceImpl(sl<AppDatabase>()),
  );

  // Repository
  sl.registerLazySingleton<UserRepository>(
        () => UserRepositoryImpl(
      remote: sl<UserRemoteDataSource>(),
      local: sl<UserLocalDataSource>(),
      connectivity: sl<ConnectivityService>(),
    ),
  );

  // Usecases
  sl.registerLazySingleton(() => GetUsers(sl<UserRepository>()));
  sl.registerLazySingleton(() => RefreshUsers(sl<UserRepository>()));
  sl.registerLazySingleton(() => SearchLocalUsers(sl<UserRepository>()));
  sl.registerLazySingleton(() => GetUserDetail(sl<UserRepository>()));
}
