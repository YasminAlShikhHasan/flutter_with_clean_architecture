import 'package:dartz/dartz.dart';
import 'package:flutter_clean/core/error/exception.dart';
import 'package:flutter_clean/core/error/failure.dart';
import 'package:flutter_clean/core/network/network_info.dart';
import 'package:flutter_clean/features/productes/data/datasources/product_local_datasources.dart';
import 'package:flutter_clean/features/productes/data/datasources/product_remote_datasource.dart';
import 'package:flutter_clean/features/productes/domain/entites/productes.dart';
import 'package:flutter_clean/features/productes/domain/repositories/product_repo.dart';
import 'package:injectable/injectable.dart';

// typedef Future<Unit> deleteOrUpdateOrAddProduct();
@injectable
class PruductRepoImpl implements ProductRepo {
  final ProductRemoteDatasource dataSource;
  final ProductLocalDatasources localdataSource;
  final NetworkInfo networkInfo;

  PruductRepoImpl({
    required this.networkInfo,
    required this.dataSource,
    required this.localdataSource,
  });
  @override
  Future<Either<Failure, List<Productes>>> getAllProdustes() async {
    if (await networkInfo.isConnected) {
      try {
        final remotDtasource = await dataSource.getallDatasource();
        localdataSource.cachProduct(remotDtasource);
        return right(remotDtasource);
      } on ServerException {
        return left(ServerFailure());
      }
    } else {
      try {
        final localData = await localdataSource.getCachAllproducts();
        return right(localData);
      } on EmptyCashException {
        return left(EmptyCachFailure());
      }
    }
  }

  // Future<Either<Failure, Unit>> _getmessage(
  //   Future<Unit> Function() getProduct,
  // ) async {
  //   if (await networkInfo.isConnected) {
  //     try {
  //       await getProduct();
  //       return right(unit);
  //     } on ServerException {
  //       return left(ServerFailure());
  //     }
  //   } else {
  //     return left(EmptyCachFailure());
  //   }
  // }
}
