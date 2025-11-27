class OrderModel {
  final int? id;
  final int userId;
  final String itemsJson; // simple JSON string of items [{id, name, qty, price}]
  final double total;
  final String status; // e.g., pending, shipped, delivered
  final String createdAt;

  OrderModel({this.id, required this.userId, required this.itemsJson, required this.total, required this.status, required this.createdAt});

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] as int?,
      userId: map['userId'] as int,
      itemsJson: map['items'] ?? '[]',
      total: (map['total'] as num).toDouble(),
      status: map['status'] ?? 'pending',
      createdAt: map['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'items': itemsJson,
      'total': total,
      'status': status,
      'createdAt': createdAt,
    };
  }
}
