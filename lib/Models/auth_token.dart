import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_token.freezed.dart';
part 'auth_token.g.dart';

@freezed
abstract class Tokens with _$Tokens {
    const factory Tokens({
        required String accessToken,
        required String refreshToken,
        required String tokenType,
        required String expiresIn,
    }) = _Tokens;

    factory Tokens.fromJson(Map<String, dynamic> json) => _$TokensFromJson(json);
}