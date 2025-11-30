import '../models/producto.dart';

abstract class DatabaseService {
  Future<void> init();
  Future<List<Producto>> getProductos();
  Future<Producto?> getProducto(int id);
  Future<int> insertProducto(Producto producto);
  Future<int> updateProducto(Producto producto);
  Future<int> deleteProducto(int id);
  Future<void> close();
}
