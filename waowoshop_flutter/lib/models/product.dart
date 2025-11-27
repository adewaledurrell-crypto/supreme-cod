class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final int stock;
  final String category;
  final int popularity;

  Product({required this.id, required this.name, required this.description, required this.price, required this.image, required this.stock, required this.category, required this.popularity});

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] as num).toDouble(),
      image: map['image'] ?? '',
      stock: map['stock'] ?? 0,
      category: map['category'] ?? 'Autre',
      popularity: map['popularity'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'stock': stock,
      'category': category,
      'popularity': popularity,
    };
  }
}
