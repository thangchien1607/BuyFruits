class FoodItem {
  final String id;
  final String name;
  final String emoji;
  final double price;
  final int quantity;

  FoodItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.price,
    this.quantity = 1,
  });

  FoodItem copyWith({int? quantity}) {
    return FoodItem(
      id: id,
      name: name,
      emoji: emoji,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }
}

class FoodCategory {
  final String name;
  final String emoji;
  final String description;
  final List<FoodItem> items;

  FoodCategory({
    required this.name,
    required this.emoji,
    required this.description,
    required this.items,
  });
}