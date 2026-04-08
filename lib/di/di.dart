import 'package:get_it/get_it.dart';
import 'package:harvest/data/datasources/local/produce_local_datasource.dart';
import 'package:harvest/data/datasources/remote/produce_remote_datasource.dart';
import 'package:harvest/data/repositories/produce_repository.dart';
import 'package:harvest/ui/home/home_viewmodel.dart';

final getIt = GetIt.instance;

Future<void> initDI() async {
  // --- DataSources ---
  getIt.registerLazySingleton(() => ProduceRemoteDataSource());
  getIt.registerLazySingleton(() => ProduceLocalDataSource());

  // --- Repositories ---
  getIt.registerLazySingleton(() => ProduceRepository(
    remoteDataSource: getIt(),
    localDataSource: getIt(),
  ));

  // --- ViewModels (Factory) ---
  getIt.registerFactory(() => HomeViewmodel(getIt()));
  // getIt.registerFactory(() => DetailViewmodel(getIt()));
}