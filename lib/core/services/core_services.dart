import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@injectable
 abstract class CoreServices {
  Dio dio = Dio();
  final String baseUrl = "https://fakestoreapi.com/products";
  late Response response;
}
