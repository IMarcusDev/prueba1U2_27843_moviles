import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsUsecase {
  final ProductRepository repository;
  GetProductsUsecase(this.repository);

  Future<List<Product>> call() => repository.getProducts();
}