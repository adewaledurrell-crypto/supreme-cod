import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/product_viewmodel.dart';
import 'package:waowoshop/ui/widgets/bottom_nav.dart';

class CatalogScreen extends StatefulWidget {
  @override
  _CatalogScreenState createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String _filter = 'Tous';
  String _sort = 'Aucun';
  final _search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context);
    final products = vm.products.where((p) => _filter == 'Tous' ? true : p.category == _filter).toList();
    if (_sort == 'Prix asc') products.sort((a,b) => a.price.compareTo(b.price));
    if (_sort == 'Prix desc') products.sort((a,b) => b.price.compareTo(a.price));
    if (_sort == 'Popularité') products.sort((a,b) => b.popularity.compareTo(a.popularity));

    return Scaffold(
      appBar: AppBar(title: Text('Catalogue')),
      body: Column(children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(children: [
            Expanded(child: TextField(controller: _search, decoration: InputDecoration(hintText: 'Rechercher...'))),
            IconButton(onPressed: () async {
              final res = await vm.search(_search.text.trim());
              showDialog(context: context, builder: (_) => AlertDialog(title: Text('Résultats'), content: SizedBox(height: 300, width: 300, child: ListView(children: res.map((p) => ListTile(title: Text(p.name), subtitle: Text(p.category))).toList())), actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Fermer'))]));
            }, icon: Icon(Icons.search))
          ]),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(children: [
            DropdownButton<String>(value: _filter, items: ['Tous', 'Électronique', 'Maison', 'Mode', 'Jouets', 'Beauté'].map((c) => DropdownMenuItem(child: Text(c), value: c)).toList(), onChanged: (v) { setState(() => _filter = v!); }),
            SizedBox(width: 12),
            DropdownButton<String>(value: _sort, items: ['Aucun','Prix asc','Prix desc','Popularité'].map((c) => DropdownMenuItem(child: Text(c), value: c)).toList(), onChanged: (v) { setState(() => _sort = v!); }),
          ]),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.72, crossAxisSpacing: 8, mainAxisSpacing: 8),
            itemCount: products.length,
            itemBuilder: (context, idx) {
              final p = products[idx];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/product', arguments: p.id),
                child: Card(
                  child: Column(children: [
                    Expanded(child: Image.network(p.image, fit: BoxFit.cover, width: double.infinity)),
                    Padding(padding: EdgeInsets.all(8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis), SizedBox(height: 4), Text('\u20AC${p.price.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold))])),
                  ]),
                ),
              );
            },
          ),
        )
      ]),
      bottomNavigationBar: BottomNav(currentIndex: 1),
    );
  }
}
