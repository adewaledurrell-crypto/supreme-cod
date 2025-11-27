import 'package:waowoshop/data/db_helper.dart';
import 'package:waowoshop/models/product.dart';

class ProductRepository {
  Future<List<Product>> fetchAll() async {
    final db = await DBHelper.instance.database;
    final res = await db.query('products');
    return res.map((e) => Product.fromMap(e)).toList();
  }

  Future<List<Product>> fetchByCategory(String category) async {
    final db = await DBHelper.instance.database;
    final res = await db.query('products', where: 'category = ?', whereArgs: [category]);
    return res.map((e) => Product.fromMap(e)).toList();
  }

  Future<Product?> fetchById(int id) async {
    final db = await DBHelper.instance.database;
    final res = await db.query('products', where: 'id = ?', whereArgs: [id]);
    if (res.isEmpty) return null;
    return Product.fromMap(res.first);
  }

  Future<List<Product>> search(String q) async {
    final db = await DBHelper.instance.database;
    final res = await db.query('products', where: 'name LIKE ? OR description LIKE ?', whereArgs: ['%$q%', '%$q%']);
    return res.map((e) => Product.fromMap(e)).toList();
  }
}
