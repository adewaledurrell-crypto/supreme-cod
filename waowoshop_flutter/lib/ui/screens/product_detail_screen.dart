import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/models/product.dart';
import 'package:waowoshop/repositories/product_repository.dart';
import 'package:waowoshop/viewmodels/cart_viewmodel.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  ProductDetailScreen({required this.productId});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Product? product;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await ProductRepository().fetchById(widget.productId);
    setState(() { product = p; loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartViewModel>(context);
    if (loading) return Scaffold(body: Center(child: CircularProgressIndicator()));
    if (product == null) return Scaffold(body: Center(child: Text('Produit introuvable')));
    return Scaffold(
      appBar: AppBar(title: Text(product!.name)),
      body: Column(children: [
        Expanded(child: Image.network(product!.image, fit: BoxFit.cover, width: double.infinity)),
        Padding(padding: EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(product!.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('\u20AC${product!.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, color: Colors.blue)),
          SizedBox(height: 8),
          Text(product!.description),
          SizedBox(height: 12),
          Row(children: [
            ElevatedButton.icon(onPressed: () { cart.add(product!); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ajouté au panier'))); }, icon: Icon(Icons.add_shopping_cart), label: Text('Ajouter')),
            SizedBox(width: 12),
            OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/checkout'), child: Text('Acheter'))
          ])
        ]))
      ]),
    );
  }
}
