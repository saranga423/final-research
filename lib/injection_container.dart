import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'core/network/api_client.dart';
import 'core/services/storage_service.dart';
import 'core/services/storage_service_impl.dart';

import 'features/authentication/data/datasources/auth_local_datasource.dart';
import 'features/authentication/data/datasources/auth_remote_datasource.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/usecases/login.dart';
import 'features/authentication/domain/usecases/register.dart';
import 'features/authentication/presentation/controllers/auth_controller.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Storage
  sl.registerLazySingleton<StorageService>(
    () => StorageServiceImpl(const FlutterSecureStorage()),
  );

  // ApiClient (depends on StorageService for token injection)
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<StorageService>()));

  // Auth datasources
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl<ApiClient>()));
  sl.registerLazySingleton(() => AuthLocalDataSource(sl<StorageService>()));

  // Auth repo
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
        remote: sl<AuthRemoteDataSource>(),
        local: sl<AuthLocalDataSource>(),
      ));

  // Usecases
  sl.registerLazySingleton(() => Login(sl<AuthRepository>()));
  sl.registerLazySingleton(() => Register(sl<AuthRepository>()));

  // Controller
  sl.registerLazySingleton(() => AuthController(
        loginUseCase: sl<Login>(),
        registerUseCase: sl<Register>(),
        repo: sl<AuthRepository>(),
      ));
}
