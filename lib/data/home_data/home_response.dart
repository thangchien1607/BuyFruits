import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:thang/data/home_data/item.dart';

part 'home_response.freezed.dart';
part 'home_response.g.dart';

// @freezed
// abstract class HomeResponse with _$HomeResponse {
//   const factory HomeResponse({
//     required List<Item> data,
//   }) = _HomeResponse;

//   factory HomeResponse.fromJson(Map<String, dynamic> json) =>
//       _$HomeResponseFromJson(json);
// }
@freezed
abstract class HomeResponse with _$HomeResponse {
  const factory HomeResponse({
    int? statusCode,
    String? message,
    required ScanDataWrapper data, // Trỏ vào lớp Wrapper thay vì List
  }) = _HomeResponse;

  factory HomeResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeResponseFromJson(json);
}

// Tạo thêm lớp Wrapper để bọc cái mảng "data" bên trong
@freezed
abstract class ScanDataWrapper with _$ScanDataWrapper {
  const factory ScanDataWrapper({
    required List<Item> data, // Đây mới là danh sách thật
  }) = _ScanDataWrapper;

  factory ScanDataWrapper.fromJson(Map<String, dynamic> json) =>
      _$ScanDataWrapperFromJson(json);
}