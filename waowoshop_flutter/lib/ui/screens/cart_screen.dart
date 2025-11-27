import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/cart_viewmodel.dart';
import 'package:waowoshop/ui/widgets/bottom_nav.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Panier')),
      body: cart.items.isEmpty
          ? Center(child: Text('Votre panier est vide'))
          : Column(children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, idx) {
                    final item = cart.items[idx];
                    return ListTile(
                      leading: Image.network(item.product.image, width: 56, height: 56, fit: BoxFit.cover),
                      title: Text(item.product.name),
                      subtitle: Text('\u20AC${item.product.price.toStringAsFixed(2)} x ${item.quantity}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(onPressed: () => cart.changeQuantity(item.product, item.quantity - 1), icon: Icon(Icons.remove)),
                        IconButton(onPressed: () => cart.changeQuantity(item.product, item.quantity + 1), icon: Icon(Icons.add)),
                      ]),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Total', style: TextStyle(fontSize: 18)), Text('\u20AC${cart.total.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
                  SizedBox(height: 8),
                  ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/checkout'), child: Text('Passer à la caisse'))
                ]),
              )
            ]),
      bottomNavigationBar: BottomNav(currentIndex: 2),
    );
  }
}
