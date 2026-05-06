// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModels _$UserModelsFromJson(Map<String, dynamic> json) => _UserModels(
  userId: json['userId'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String? ?? '',
  profilePic: json['profilePic'] as String? ?? '',
  description: json['description'] as String?,
  birthday: json['birthday'] as String?,
  phone: json['phone'] as String?,
  methodSignUp: json['methodSignUp'] as String?,
  role: json['role'] as String?,
  gender: (json['gender'] as num?)?.toInt(),
  fcmToken: json['fcmToken'] as String?,
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$UserModelsToJson(_UserModels instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'username': instance.username,
      'email': instance.email,
      'displayName': instance.displayName,
      'profilePic': instance.profilePic,
      'description': instance.description,
      'birthday': instance.birthday,
      'phone': instance.phone,
      'methodSignUp': instance.methodSignUp,
      'role': instance.role,
      'gender': instance.gender,
      'fcmToken': instance.fcmToken,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt,
    };
