class Item {
  final String key;
  final String label;
  final String imageUrl;

  Item({required this.key, required this.label, required this.imageUrl});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      key: json['key'] as String,
      label: json['label'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}