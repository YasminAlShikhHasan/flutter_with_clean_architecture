import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_clean/core/error/exception.dart';
import 'package:flutter_clean/features/productes/data/modeles/product_model.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';


abstract class ProductLocalDatasources {
  Future<List<ProductModel>> getCachAllproducts();
  Future<Unit> cachProduct(List<ProductModel> productModel);
}

@injectable
class ProductLocalDatasourcesimpl implements ProductLocalDatasources {
  final SharedPreferences sharedPreferences;

  ProductLocalDatasourcesimpl({required this.sharedPreferences});

  @override
  Future<Unit> cachProduct(List<ProductModel> productModel) {
    List productes = productModel
        .map<Map<String, dynamic>>((productModel) => productModel.toMap())
        .toList();
    sharedPreferences.setString("Cached_Product", json.encode(productes));
    return Future.value(unit);
  }

  @override
  Future<List<ProductModel>> getCachAllproducts() {
    final cacheProduct = sharedPreferences.getString("Cached_Product");
    if (cacheProduct != null) {
      List decodeProduct = json.decode(cacheProduct);

      final List<ProductModel> product = (decodeProduct)
            .map((e) => ProductModel.fromMap(e))
            .toList();
      return Future.value(product);
    } else {
      throw EmptyCashException();
    }
  }
}
