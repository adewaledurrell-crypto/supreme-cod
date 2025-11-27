import 'package:flutter/material.dart';
import 'package:waowoshop/models/user.dart';
import 'package:waowoshop/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();
  UserModel? user;
  bool loading = false;

  Future<bool> login(String email, String password) async {
    loading = true; notifyListeners();
    final res = await _repo.login(email, password);
    loading = false;
    if (res != null) {
      user = res;
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    loading = true; notifyListeners();
    final res = await _repo.register(name, email, password);
    loading = false;
    if (res != null) {
      user = res;
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  void logout() {
    user = null;
    notifyListeners();
  }

  Future<bool> resetPassword(String email, String newPassword) async {
    loading = true; notifyListeners();
    final ok = await _repo.resetPassword(email, newPassword);
    loading = false; notifyListeners();
    return ok;
  }
}
