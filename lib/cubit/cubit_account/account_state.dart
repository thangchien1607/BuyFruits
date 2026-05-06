part of 'account_cubit.dart';

@freezed
abstract class AccountState with _$AccountState {
  const factory AccountState.initial() = _Initial;
  const factory AccountState.loading() = _Loading;
  const factory AccountState.loaded({
    required String userId,
    required String username,
    required String email,
    required String displayName,
    required String profilePic,
  }) = _Loaded;
  const factory AccountState.error(String message) = _Error;
}
