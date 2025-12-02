
import 'package:pruebau2_27843_app/src/domain/entities/product.dart';
import 'package:pruebau2_27843_app/src/domain/usecases/create_product_usecase.dart';
import 'package:pruebau2_27843_app/src/domain/usecases/delete_product_usecase.dart';
import 'package:pruebau2_27843_app/src/domain/usecases/get_products_usecase.dart';
import 'package:pruebau2_27843_app/src/domain/usecases/update_product_usecase.dart';
import 'package:pruebau2_27843_app/src/presentation/viewmodels/base_viewmodel.dart';

class ProductViewModel extends BaseViewModel {
  final GetProductsUsecase getProductsUsecase;
  final CreateProductUsecase createProductUsecase;
  final UpdateProductUsecase updateProductUsecase;
  final DeleteProductUsecase deleteProductUsecase;

  List<Product> originList = [];

  List<Product> filteredList = [];

  List<Product> displayedProducts = [];

  int paginaActual = 0;
  final int paginas = 6;
  bool isPaginationLoading = false;
  bool existProducts = true;
  String busquedaActual = "";

  ProductViewModel(
    this.getProductsUsecase,
    this.createProductUsecase,
    this.updateProductUsecase,
    this.deleteProductUsecase,
  );

  Future<void> cargarProductos() async {
    setLoading(true);
    paginaActual = 0;
    busquedaActual = "";
    existProducts = true;
    displayedProducts.clear();

    try {
      originList = await getProductsUsecase();
      filteredList = List.from(originList);
      
      calcularPaginacion();
    } catch (e) {
      print("Error cargando: $e");
    } finally {
      setLoading(false);
    }
  }

  void search(String query) {
    busquedaActual = query;
    paginaActual = 0;
    displayedProducts.clear();
    existProducts = true;

    if (query.isEmpty) {
      filteredList = List.from(originList);
    } else {
      filteredList = originList
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    calcularPaginacion();
    notifyListeners();
  }

  void cargarMasProductos() {
    if (isPaginationLoading || !existProducts) return;
    
    isPaginationLoading = true;
    notifyListeners();

    Future.delayed(const Duration(milliseconds: 500), () {
      calcularPaginacion();
      isPaginationLoading = false;
      notifyListeners();
    });
  }

  void calcularPaginacion() {
    int start = paginaActual * paginas;
    int end = start + paginas;

    if (end >= filteredList.length) {
      end = filteredList.length;
      existProducts = false;
    }

    if (start < filteredList.length) {
      final siguienteBloque = filteredList.sublist(start, end);
      displayedProducts.addAll(siguienteBloque);
      paginaActual++;
    } else {
      existProducts = false;
    }
  }

  Future<void> agregarProducto(Product p) async {
    setLoading(true);
    try {
      await createProductUsecase(p);
      await cargarProductos();
    } catch (e) {
      setLoading(false);
    }
  }
  
  Future<void> actualizarProducto(String id, Product p) async {
    setLoading(true);
    try {
      await updateProductUsecase(id, p);
      await cargarProductos();
    } catch (e) {
      setLoading(false);
    }
  }

  Future<void> eliminarProducto(String id) async {
    setLoading(true);
    try {
      await deleteProductUsecase(id);
      await cargarProductos();
    } catch (e) {
      setLoading(false);
    }
  }
}