// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  key: json['key'] as String,
  label: json['label'] as String,
  imageUrl: json['imageUrl'] as String,
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'imageUrl': instance.imageUrl,
};
