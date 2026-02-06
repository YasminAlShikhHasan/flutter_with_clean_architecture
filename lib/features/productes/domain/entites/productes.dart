import 'package:equatable/equatable.dart';

class Productes extends Equatable {
  final int id;
  final String title;
  final num price;
  final String description;
  final String image;
 const  Productes({
    required this.description,
    required this.id,
    required this.image,
    required this.price,
    required this.title,
  });
  @override
  List<Object?> get props => [id, title, price, description, image];
}
