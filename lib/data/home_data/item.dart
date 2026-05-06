import 'package:json_annotation/json_annotation.dart';

part 'item.g.dart';

@JsonSerializable()
class Item {
  final String key;
  final String label;
  final String imageUrl;

  Item({required this.key, required this.label, required this.imageUrl});

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
  
  Map<String, dynamic> toJson() => _$ItemToJson(this);
}