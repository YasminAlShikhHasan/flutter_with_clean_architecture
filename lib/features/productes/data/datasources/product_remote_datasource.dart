import 'package:flutter_clean/core/error/exception.dart';
import 'package:flutter_clean/core/services/core_services.dart';
import 'package:flutter_clean/features/productes/data/modeles/product_model.dart';
import 'package:injectable/injectable.dart';


abstract class ProductRemoteDatasource extends CoreServices {
  Future<List<ProductModel>> getallDatasource();
}
@injectable
class ProductRemotedatasourceImpl extends ProductRemoteDatasource {
  @override
  Future<List<ProductModel>> getallDatasource() async {
    response = await dio.get(baseUrl);
    if (response.statusCode == 200) {
      final List<ProductModel> productes = (response.data as List)
            .map((e) => ProductModel.fromMap(e))
            .toList();
      return productes;
    } else {
      throw ServerException();
    }
  }
}
