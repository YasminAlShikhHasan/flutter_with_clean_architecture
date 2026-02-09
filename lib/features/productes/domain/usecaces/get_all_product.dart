import 'package:dartz/dartz.dart';
import 'package:flutter_clean/core/error/failure.dart';
import 'package:flutter_clean/features/productes/domain/entites/productes.dart';
import 'package:flutter_clean/features/productes/domain/repositories/product_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllProductUseCase {
  final ProductRepo productRepo;

  GetAllProductUseCase({required this.productRepo});
  Future<Either<Failure, List<Productes>>> call() async {
    return await productRepo.getAllProdustes();
  }
}
