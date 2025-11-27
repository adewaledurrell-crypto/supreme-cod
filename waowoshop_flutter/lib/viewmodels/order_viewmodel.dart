import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:waowoshop/models/order.dart';
import 'package:waowoshop/repositories/order_repository.dart';

class OrderViewModel extends ChangeNotifier {
  final OrderRepository _repo = OrderRepository();
  List<OrderModel> orders = [];
  bool loading = false;

  Future<void> loadForUser(int userId) async {
    loading = true; notifyListeners();
    orders = await _repo.fetchByUser(userId);
    loading = false; notifyListeners();
  }

  Future<bool> placeOrder(OrderModel order) async {
    final id = await _repo.createOrder(order);
    return id > 0;
  }

  Future<bool> updateStatus(int id, String status) async {
    final ok = await _repo.updateStatus(id, status);
    if (ok) {
      final idx = orders.indexWhere((o) => o.id == id);
      if (idx >= 0) { orders[idx] = OrderModel(id: orders[idx].id, userId: orders[idx].userId, itemsJson: orders[idx].itemsJson, total: orders[idx].total, status: status, createdAt: orders[idx].createdAt); notifyListeners(); }
    }
    return ok;
  }
}
