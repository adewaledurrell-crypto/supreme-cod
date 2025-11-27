import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:waowoshop/data/db_helper.dart';
import 'package:waowoshop/models/user.dart';

class AuthRepository {
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  Future<UserModel?> login(String email, String password) async {
    final db = await DBHelper.instance.database;
    final hashed = _hashPassword(password);
    final res = await db.query('users', where: 'email = ? AND password = ?', whereArgs: [email, hashed]);
    if (res.isEmpty) return null;
    return UserModel.fromMap(res.first);
  }

  Future<UserModel?> register(String name, String email, String password) async {
    final db = await DBHelper.instance.database;
    final hashed = _hashPassword(password);
    final newUser = UserModel(name: name, email: email, password: hashed);
    try {
      final id = await db.insert('users', newUser.toMap());
      return UserModel(id: id, name: name, email: email, password: hashed);
    } catch (e) {
      return null;
    }
  }

  Future<bool> resetPassword(String email, String newPassword) async {
    final db = await DBHelper.instance.database;
    final hashed = _hashPassword(newPassword);
    final updated = await db.update('users', {'password': hashed}, where: 'email = ?', whereArgs: [email]);
    return updated > 0;
  }
}
