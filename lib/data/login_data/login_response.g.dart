// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TokenData _$TokenDataFromJson(Map<String, dynamic> json) => _TokenData(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String,
  tokenType: json['tokenType'] as String,
  expiresIn: json['expiresIn'] as String,
);

Map<String, dynamic> _$TokenDataToJson(_TokenData instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'tokenType': instance.tokenType,
      'expiresIn': instance.expiresIn,
    };

_UserData _$UserDataFromJson(Map<String, dynamic> json) => _UserData(
  userId: json['userId'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String,
  profilePic: json['profilePic'] as String,
);

Map<String, dynamic> _$UserDataToJson(_UserData instance) => <String, dynamic>{
  'userId': instance.userId,
  'username': instance.username,
  'email': instance.email,
  'displayName': instance.displayName,
  'profilePic': instance.profilePic,
};

_LoginData _$LoginDataFromJson(Map<String, dynamic> json) => _LoginData(
  user: UserData.fromJson(json['user'] as Map<String, dynamic>),
  tokens: TokenData.fromJson(json['tokens'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LoginDataToJson(_LoginData instance) =>
    <String, dynamic>{'user': instance.user, 'tokens': instance.tokens};

_LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    _LoginResponse(
      data: LoginData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseToJson(_LoginResponse instance) =>
    <String, dynamic>{'data': instance.data};
