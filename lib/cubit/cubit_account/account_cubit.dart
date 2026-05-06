import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:thang/data/login_data/login_response.dart';
import 'package:thang/data/account_data/account_response.dart';
import 'package:thang/api/account_api/account_api.dart';
import 'package:thang/storage/storage.dart';
import 'package:thang/models/user_models.dart';

part 'account_state.dart';
part 'account_cubit.freezed.dart';

class AccountCubit extends Cubit<AccountState> {
  AccountCubit() : super(const AccountState.initial());

  void loadUserData(LoginResponse loginResponse) {
    try {
      emit(const AccountState.loading());
      final user = loginResponse.data.user;
      emit(AccountState.loaded(
        userId: user.userId,
        username: user.username,
        email: user.email,
        displayName: user.displayName,
        profilePic: user.profilePic,
      ));
    } catch (e) {
      emit(AccountState.error("Lỗi tải dữ liệu: ${e.toString()}"));
    }
  }
  Future<void> getUserInfo() async {
    emit(const AccountState.loading());
    try {
      final token = await Storage.getToken();
      if (token == null || token.isEmpty) {
        emit(const AccountState.error("Không tìm thấy phiên đăng nhập."));
        return;
      }

      final dio = Dio();
      dio.options.contentType = Headers.jsonContentType;
      dio.options.headers = {'Authorization': 'Bearer $token'};

      final response = await AccountApi(dio).getUserInfo();
      final user = response.data.userInfo;

      emit(AccountState.loaded(
        userId: user.userId,
        username: user.username,
        email: user.email,
        displayName: user.displayName,
        profilePic: user.profilePic,
      ));
    } on DioException catch (e) {
      emit(AccountState.error("Lỗi mạng: ${e.message}"));
    } catch (e) {
      emit(AccountState.error("Lỗi tải thông tin: ${e.toString()}"));
    }
  }

  void reset() {
    emit(const AccountState.initial());
  }
}
