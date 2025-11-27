import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/cart_viewmodel.dart';
import 'package:waowoshop/viewmodels/order_viewmodel.dart';
import 'package:waowoshop/viewmodels/auth_viewmodel.dart';
import 'package:waowoshop/models/order.dart';
import 'dart:convert';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Paiement')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          Text('Mock Payment', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Expanded(child: ListView(children: cart.items.map((i) => ListTile(title: Text(i.product.name), trailing: Text('\u20AC${i.total.toStringAsFixed(2)}'))).toList())),
          SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Total', style: TextStyle(fontSize: 18)), Text('\u20AC${cart.total.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
          SizedBox(height: 12),
          ElevatedButton(onPressed: () async {
            // Mock checkout: if user logged, save order in DB via OrderViewModel
            final auth = Provider.of<AuthViewModel>(context, listen: false);
            final orderVm = Provider.of<OrderViewModel>(context, listen: false);
            if (auth.user != null) {
              final items = cart.items.map((i) => {'id': i.product.id, 'name': i.product.name, 'qty': i.quantity, 'price': i.product.price}).toList();
              final orderModel = OrderModel(
                userId: auth.user!.id!,
                itemsJson: jsonEncode(items),
                total: cart.total,
                status: 'pending',
                createdAt: DateTime.now().toIso8601String(),
              );
              await orderVm.placeOrder(orderModel);
            }
            // Clear cart and show confirmation
            cart.clear();
            showDialog(context: context, builder: (_) => AlertDialog(title: Text('Commande passée'), content: Text('Merci! Votre paiement a été simulé.'), actions: [TextButton(onPressed: () { Navigator.pop(context); Navigator.pushReplacementNamed(context, '/home'); }, child: Text('OK'))]));
          }, child: Text('Payer (simulation)'))
        ]),
      ),
    );
  }
}
