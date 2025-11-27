import 'package:flutter/material.dart';
import 'package:waowoshop/models/cart_item.dart';
import 'package:waowoshop/models/product.dart';

class CartViewModel extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void add(Product product) {
    final idx = _items.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      _items[idx].quantity += 1;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere((c) => c.product.id == product.id);
    notifyListeners();
  }

  void changeQuantity(Product product, int qty) {
    final idx = _items.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      _items[idx].quantity = qty;
      if (qty <= 0) _items.removeAt(idx);
      notifyListeners();
    }
  }

  double get total => _items.fold(0, (t, c) => t + c.total);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
