import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/producto.dart';
import 'database_service.dart';

class DatabaseIoImpl implements DatabaseService {
  static final DatabaseIoImpl instance = DatabaseIoImpl._init();
  Database? _db;
  bool _initialized = false;

  DatabaseIoImpl._init();

  @override
  Future<void> init() async {
    if (_initialized && _db != null) return;

    String dbPath;
    
    try {
      final directory = await getApplicationDocumentsDirectory();
      dbPath = join(directory.path, 'productos.db');
    } catch (e) {
      final databasesPath = await getDatabasesPath();
      dbPath = join(databasesPath, 'productos.db');
    }

    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: _createDB,
    );
    _initialized = true;
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const integerType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE productos (
        id $idType,
        nombre $textType,
        descripcion $textType,
        precio $realType,
        cantidad $integerType,
        fechaCreacion $textType
      )
    ''');
  }

  @override
  Future<List<Producto>> getProductos() async {
    if (_db == null) await init();
    const orderBy = 'fechaCreacion DESC';
    final result = await _db!.query('productos', orderBy: orderBy);
    return result.map((map) => Producto.fromMap(map)).toList();
  }

  @override
  Future<Producto?> getProducto(int id) async {
    if (_db == null) await init();
    final maps = await _db!.query(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Producto.fromMap(maps.first);
    }
    return null;
  }

  @override
  Future<int> insertProducto(Producto producto) async {
    if (_db == null) await init();
    return await _db!.insert('productos', producto.toMap());
  }

  @override
  Future<int> updateProducto(Producto producto) async {
    if (_db == null) await init();
    return await _db!.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
  }

  @override
  Future<int> deleteProducto(int id) async {
    if (_db == null) await init();
    return await _db!.delete(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> close() async {
    await _db?.close();
    _db = null;
    _initialized = false;
  }
}
