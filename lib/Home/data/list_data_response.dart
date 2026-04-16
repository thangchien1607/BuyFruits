import 'package:thang/Home/data/item.dart';

class ListDataResponse {
  final List<Item> items;

  ListDataResponse({required this.items});

  factory ListDataResponse.fromJson(Map<String, dynamic> json) {
    var itemsJson = json['data']['data'] as List;
    List<Item> itemsList = itemsJson.map((item) => Item.fromJson(item)).toList();
    return ListDataResponse(items: itemsList);
  }
}