import 'package:dio/dio.dart';

 abstract class CoreServices {
  Dio dio = Dio();
  final String baseUrl = "https://fakestoreapi.com/products";
  late Response response;
}
