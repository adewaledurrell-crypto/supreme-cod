import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/product_viewmodel.dart';
import 'package:waowoshop/ui/widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('WaowoShop'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/catalog'), icon: Icon(Icons.search))
        ],
      ),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Catégories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                SizedBox(
                  height: 80,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Électronique', 'Maison', 'Mode', 'Jouets', 'Beauté']
                        .map((c) => Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: Chip(label: Text(c)),
                            ))
                        .toList(),
                  ),
                ),
                SizedBox(height: 12),
                Text('Recommandés', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.recommended.length,
                    itemBuilder: (context, idx) {
                      final p = vm.recommended[idx];
                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/product', arguments: p.id),
                        child: Container(
                          width: 160,
                          margin: EdgeInsets.only(right: 8),
                          child: Card(
                            child: Column(children: [
                              Expanded(child: Image.network(p.image, fit: BoxFit.cover, width: double.infinity)),
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                                  SizedBox(height: 4),
                                  Text('${p.price.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold)),
                                ]),
                              )
                            ]),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ]),
            ),
      bottomNavigationBar: BottomNav(currentIndex: 0),
    );
  }
}
