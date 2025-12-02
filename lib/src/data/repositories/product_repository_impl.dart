import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasource/product_api_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApiDatasource datasource;

  ProductRepositoryImpl(this.datasource);

  @override
  Future<List<Product>> getProducts() async {
    return await datasource.fetchAll();
  }

  @override
  Future<Product> createProduct(Product product) async {
    final productModel = ProductModel(
      id: product.id,
      name: product.name,
      price: product.price,
      stock: product.stock,
      category: product.category,
      image: product.image, 
    );
    return await datasource.create(productModel.toJson());
  }

  @override
  Future<Product> updateProduct(String id, Product product) async {
    final productModel = ProductModel(
      id: id,
      name: product.name,
      price: product.price,
      stock: product.stock,
      category: product.category,
      image: product.image,
    );
    return await datasource.update(id, productModel.toJson());
  }

  @override
  Future<bool> deleteProduct(String id) async {
    return await datasource.delete(id);
  }
}