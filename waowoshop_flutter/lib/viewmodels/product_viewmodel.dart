import 'package:flutter/material.dart';
import 'package:waowoshop/models/product.dart';
import 'package:waowoshop/repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _repo = ProductRepository();
  List<Product> products = [];
  List<Product> recommended = [];
  bool loading = false;

  ProductViewModel() {
    loadAll();
  }

  Future<void> loadAll() async {
    loading = true;
    notifyListeners();
    products = await _repo.fetchAll();
    recommended = List.from(products)..sort((a,b) => b.popularity.compareTo(a.popularity));
    if (recommended.length > 6) recommended = recommended.sublist(0,6);
    loading = false;
    notifyListeners();
  }

  Future<List<Product>> search(String q) async {
    return await _repo.search(q);
  }
}
