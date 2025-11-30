import 'package:hive_flutter/hive_flutter.dart';
import '../models/producto.dart';
import 'database_service.dart';

class DatabaseIoImpl implements DatabaseService {
  static final DatabaseIoImpl instance = DatabaseIoImpl._init();
  Box? _box;
  bool _initialized = false;
  int _nextId = 1;

  DatabaseIoImpl._init();

  @override
  Future<void> init() async {
    if (_initialized && _box != null) return;

    await Hive.initFlutter();
    _box = await Hive.openBox('productosBox');
    
    if (_box!.isNotEmpty) {
      final maxId = _box!.values
          .map((e) => (e as Map)['id'] as int?)
          .whereType<int>()
          .fold<int>(0, (max, id) => id > max ? id : max);
      _nextId = maxId + 1;
    }
    
    _initialized = true;
  }

  @override
  Future<List<Producto>> getProductos() async {
    if (_box == null) await init();
    
    final productos = <Producto>[];
    for (var i = 0; i < _box!.length; i++) {
      final value = _box!.getAt(i);
      if (value != null) {
        try {
          final map = Map<String, dynamic>.from(value as Map);
          productos.add(Producto.fromMap(map));
        } catch (e) {
        }
      }
    }
    
    productos.sort((a, b) => b.fechaCreacion.compareTo(a.fechaCreacion));
    return productos;
  }

  @override
  Future<Producto?> getProducto(int id) async {
    if (_box == null) await init();
    
    for (var i = 0; i < _box!.length; i++) {
      final value = _box!.getAt(i);
      if (value != null) {
        try {
          final map = Map<String, dynamic>.from(value as Map);
          if (map['id'] == id) {
            return Producto.fromMap(map);
          }
        } catch (e) {
        }
      }
    }
    return null;
  }

  @override
  Future<int> insertProducto(Producto producto) async {
    if (_box == null) await init();
    
    final productoMap = producto.toMap();
    if (productoMap['id'] == null) {
      productoMap['id'] = _nextId++;
    }
    
    await _box!.add(productoMap);
    return productoMap['id'] as int;
  }

  @override
  Future<int> updateProducto(Producto producto) async {
    if (_box == null) await init();
    if (producto.id == null) return 0;
    
    for (var i = 0; i < _box!.length; i++) {
      final value = _box!.getAt(i);
      if (value != null) {
        try {
          final map = Map<String, dynamic>.from(value as Map);
          if (map['id'] == producto.id) {
            await _box!.putAt(i, producto.toMap());
            return 1;
          }
        } catch (e) {
        }
      }
    }
    return 0;
  }

  @override
  Future<int> deleteProducto(int id) async {
    if (_box == null) await init();
    
    for (var i = 0; i < _box!.length; i++) {
      final value = _box!.getAt(i);
      if (value != null) {
        try {
          final map = Map<String, dynamic>.from(value as Map);
          if (map['id'] == id) {
            await _box!.deleteAt(i);
            return 1;
          }
        } catch (e) {
        }
      }
    }
    return 0;
  }

  @override
  Future<void> close() async {
    await _box?.close();
    _box = null;
    _initialized = false;
  }
}
