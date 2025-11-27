import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;
  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('waowoshop.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final dbPath = join(documentsDirectory.path, filePath);
    return await openDatabase(dbPath, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT UNIQUE,
        password TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY,
        name TEXT,
        description TEXT,
        price REAL,
        image TEXT,
        stock INTEGER,
        category TEXT,
        popularity INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        items TEXT,
        total REAL,
        status TEXT,
        createdAt TEXT
      )
    ''');

    await _seedProducts(db);
  }

  Future<void> _seedProducts(Database db) async {
    final products = _mockProducts();
    Batch batch = db.batch();
    for (var p in products) {
      batch.insert('products', p, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  List<Map<String, dynamic>> _mockProducts() {
    final now = DateTime.now();
    List<Map<String, dynamic>> items = [];
    final categories = ['Électronique', 'Maison', 'Mode', 'Jouets', 'Beauté'];
    for (int i = 1; i <= 20; i++) {
      items.add({
        'id': i,
        'name': 'Produit $i',
        'description': 'Description détaillée du produit $i. Idéal pour votre quotidien.',
        'price': (5 + i * 3).toDouble(),
        'image': 'https://picsum.photos/seed/waowo$i/400/300',
        'stock': (5 + i % 7),
        'category': categories[i % categories.length],
        'popularity': (20 - i),
      });
    }
    return items;
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
