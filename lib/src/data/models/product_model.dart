import 'package:pruebau2_27843_app/src/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.stock,
    required super.category,
    required super.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['title'] ?? 'Sin nombre',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      stock: json['rating'] != null ? (json['rating']['count'] as num).toInt() : 10,
      category: json['category'] ?? 'General',
      image: json['image'] ?? 'https://via.placeholder.com/150',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": name,
      "price": price,
      "description": "Created via App",
      "image": image,
      "category": category,
    };
  }
}