import 'package:dartz/dartz.dart';
import 'package:flutter_clean/core/error/failure.dart';
import 'package:flutter_clean/features/productes/domain/entites/productes.dart';

abstract class ProductRepo {
 Future<Either<Failure,List<Productes>>> getAllProdustes();
}
