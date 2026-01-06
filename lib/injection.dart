// import 'package:get_it/get_it.dart';
// import 'core/network/api_client.dart';
// import 'feature/auth/data/datasources/auth_remote_datasources.dart';
// import 'feature/auth/data/repositories_impl/auth_repositories_impl.dart';
// import 'feature/auth/domain/usecases/login_usecase.dart';
// import 'feature/auth/domain/usecases/register_usecases.dart';
// import 'feature/auth/presentation/bloc/login_bloc.dart';
// import 'feature/auth/presentation/bloc/register_bloc.dart';
//
// final sl = GetIt.instance;
//
// Future<void> init() async {
//   // API CLIENT
//   sl.registerLazySingleton(() => ApiClient("https://api.yourcryptoapp.com"));
//
//   // DATASOURCE
//   sl.registerLazySingleton<AuthRemoteDataSource>(
//         () => AuthRemoteDataSourceImpl(client: sl()),
//   );
//
//   // REPOSITORY
//   sl.registerLazySingleton(
//         () => AuthRepositoryImpl(sl()),
//   );
//
//   // USECASE
//   sl.registerLazySingleton(() => LoginUsecase(sl()));
//   sl.registerLazySingleton(() => RegisterUsecase(sl()));
//
//   // BLoC
//   sl.registerFactory(() => LoginBloc(sl()));
//   sl.registerFactory(() => RegisterBloc(sl()));
// }


import 'package:get_it/get_it.dart';
import 'core/network/api_client.dart';

import 'feature/auth/data/datasources/auth_remote_datasources.dart';
import 'feature/auth/data/repositories_impl/auth_repositories_impl.dart';
import 'feature/auth/domain/repositories/auth_repositories.dart';

import 'feature/auth/domain/usecases/login_usecase.dart';
import 'feature/auth/domain/usecases/register_usecases.dart';

import 'feature/auth/presentation/bloc/login_bloc.dart';
import 'feature/auth/presentation/bloc/register_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {

  // API CLIENT
  sl.registerLazySingleton(() => ApiClient("http://192.168.43.239:5000"));

  // DATASOURCE
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(client: sl()),
  );

  // REPOSITORY (IMPORTANT FIX)
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl()),
  );

  // USECASES
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => RegisterUsecase(sl()));

  // BLOCS
  sl.registerFactory(() => LoginBloc(sl()));
  sl.registerFactory(() => RegisterBloc(sl()));
}
