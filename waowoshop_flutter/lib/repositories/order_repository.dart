import 'dart:convert';
import 'package:waowoshop/data/db_helper.dart';
import 'package:waowoshop/models/order.dart';

class OrderRepository {
  Future<int> createOrder(OrderModel order) async {
    final db = await DBHelper.instance.database;
    return await db.insert('orders', order.toMap());
  }

  Future<List<OrderModel>> fetchByUser(int userId) async {
    final db = await DBHelper.instance.database;
    final res = await db.query('orders', where: 'userId = ?', whereArgs: [userId], orderBy: 'id DESC');
    return res.map((e) => OrderModel.fromMap(e)).toList();
  }

  Future<bool> updateStatus(int id, String status) async {
    final db = await DBHelper.instance.database;
    final count = await db.update('orders', {'status': status}, where: 'id = ?', whereArgs: [id]);
    return count > 0;
  }
}
