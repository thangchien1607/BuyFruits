import "package:freezed_annotation/freezed_annotation.dart";
import "package:json_annotation/json_annotation.dart";

part 'user_models.freezed.dart';
part 'user_models.g.dart';

@freezed
abstract class UserModels with _$UserModels {
    const factory UserModels({
        required String userId,
        required String username,
        required String email,
        @Default('') String displayName,
        @Default('') String profilePic,
        String? description,
        String? birthday,
        String? phone,
        String? methodSignUp,
        String? role,
        int? gender,
        String? fcmToken,
        bool? isActive,
        String? createdAt,
    }) = _UserModels;

    factory UserModels.fromJson(Map<String, dynamic> json) => _$UserModelsFromJson(json);
}
