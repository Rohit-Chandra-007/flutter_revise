class AppCartItem {
  final String id;
  final String name;
  final double price;
  final int quantity;

  const AppCartItem({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
  });

  AppCartItem copyWith({
    String? id,
    String? name,
    double? price,
    int? quantity,
  }) {
    return AppCartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  factory AppCartItem.fromJson(Map<String, dynamic> json) {
    return AppCartItem(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'price': price, 'quantity': quantity};
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppCartItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          price == other.price &&
          quantity == other.quantity;

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ price.hashCode ^ quantity.hashCode;
}
