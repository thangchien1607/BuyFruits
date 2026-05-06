// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountResponse _$AccountResponseFromJson(Map<String, dynamic> json) =>
    _AccountResponse(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: AccountData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountResponseToJson(_AccountResponse instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

_AccountData _$AccountDataFromJson(Map<String, dynamic> json) => _AccountData(
  userInfo: UserModels.fromJson(json['userInfo'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AccountDataToJson(_AccountData instance) =>
    <String, dynamic>{'userInfo': instance.userInfo};
