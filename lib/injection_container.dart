// import 'package:flutter_clean/core/network/network_info.dart';
// import 'package:flutter_clean/features/productes/data/datasources/product_local_datasources.dart';
// import 'package:flutter_clean/features/productes/data/datasources/product_remote_datasource.dart';
// import 'package:flutter_clean/features/productes/data/repositories/pruduct_repo_impl.dart';
// import 'package:flutter_clean/features/productes/domain/repositories/product_repo.dart';
// import 'package:flutter_clean/features/productes/domain/usecaces/get_all_product.dart';
// import 'package:flutter_clean/features/productes/presentation/bloc/cubit/pruduct_cubit_cubit.dart';
// import 'package:get_it/get_it.dart';
// import 'package:internet_connection_checker/internet_connection_checker.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// final sl = GetIt.instance;
// Future<void> init() async {
//   // bloc
//   sl.registerFactory(() => PruductCubit(GetAllProductUseCase(productRepo: sl()))..gitPOst());
//   // UseCase
//   sl.registerLazySingleton(() => GetAllProductUseCase(productRepo: sl()));
//   // repositories
//   sl.registerLazySingleton<ProductRepo>(
//     () => PruductRepoImpl(
//       dataSource: sl(),
//       localdataSource: sl(),
//       networkInfo: sl(),
//     ),
//   );
//   // datasource
//   sl.registerLazySingleton<ProductRemoteDatasource>(
//     () => ProductRemotedatasourceImpl(),
//   );
//   sl.registerLazySingleton<ProductLocalDatasources>(
//     () => ProductLocalDatasourcesimpl(sharedPreferences: sl()),
//   );
//   // core
//   sl.registerLazySingleton<NetworkInfo>(
//     () => NetworkinfoImpl(connectionChecker: sl()),
//   );
//   // external
//   final sharedPreferences = await SharedPreferences.getInstance();
//   sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
//   sl.registerLazySingleton(() =>InternetConnectionChecker.createInstance() );
// }
