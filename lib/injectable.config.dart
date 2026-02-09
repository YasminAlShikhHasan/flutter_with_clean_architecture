// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/material.dart' as _i409;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import 'core/network/network_info.dart' as _i75;
import 'features/productes/data/datasources/product_local_datasources.dart'
    as _i647;
import 'features/productes/data/datasources/product_remote_datasource.dart'
    as _i808;
import 'features/productes/data/repositories/pruduct_repo_impl.dart' as _i551;
import 'features/productes/domain/repositories/product_repo.dart' as _i1054;
import 'features/productes/domain/usecaces/get_all_product.dart' as _i651;
import 'features/productes/presentation/bloc/cubit/pruduct_cubit_cubit.dart'
    as _i796;
import 'features/productes/presentation/pages/get_all_productes_page.dart'
    as _i182;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i808.ProductRemotedatasourceImpl>(
      () => _i808.ProductRemotedatasourceImpl(),
    );
    gh.factory<_i182.GetAllProductesPage>(
      () => _i182.GetAllProductesPage(key: gh<_i409.Key>()),
    );
    gh.factory<_i551.PruductRepoImpl>(
      () => _i551.PruductRepoImpl(
        networkInfo: gh<_i75.NetworkInfo>(),
        dataSource: gh<_i808.ProductRemoteDatasource>(),
        localdataSource: gh<_i647.ProductLocalDatasources>(),
      ),
    );
    gh.factory<_i651.GetAllProductUseCase>(
      () => _i651.GetAllProductUseCase(productRepo: gh<_i1054.ProductRepo>()),
    );
    gh.factory<_i647.ProductLocalDatasourcesimpl>(
      () => _i647.ProductLocalDatasourcesimpl(
        sharedPreferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.factory<_i796.PruductCubit>(
      () => _i796.PruductCubit(gh<_i651.GetAllProductUseCase>()),
    );
    return this;
  }
}
