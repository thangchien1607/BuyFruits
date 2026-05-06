import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:thang/models/user_models.dart'; // Đổi đường dẫn cho đúng dự án của bạn

part 'account_response.freezed.dart';
part 'account_response.g.dart';

@freezed
abstract class AccountResponse with _$AccountResponse {
  const factory AccountResponse({
    int? statusCode,
    String? message,
    required AccountData data,
  }) = _AccountResponse;

  factory AccountResponse.fromJson(Map<String, dynamic> json) =>
      _$AccountResponseFromJson(json);
}

@freezed
abstract class AccountData with _$AccountData {
  const factory AccountData({
    required UserModels userInfo, 
  }) = _AccountData;

  factory AccountData.fromJson(Map<String, dynamic> json) =>
      _$AccountDataFromJson(json);
}