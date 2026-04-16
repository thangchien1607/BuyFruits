import 'package:bloc/bloc.dart';
import 'package:thang/Login/Cubit/login_state.dart';
import 'package:dio/dio.dart';
import 'package:thang/storage/storage.dart';
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInit());

  final Dio dio = Dio();

  Future<void> login(String email, String password) async {

    emit (LoginLoading());

    try {
      final response = await dio.post(
        'https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/auth-service/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 && response.data != null) {
        final Map<String, dynamic> responseData = response.data is Map ? response.data as Map<String, dynamic> : {};
        
        Map<String, dynamic>? data = responseData;
        if (responseData.containsKey('data') && responseData['data'] is Map) {
          data = responseData['data'] as Map<String, dynamic>;
        }

        String? accessToken;

        if (data.containsKey('tokens') && data['tokens'] != null && data['tokens']['accessToken'] != null) {
          accessToken = data['tokens']['accessToken'];
        } else if (responseData.containsKey('tokens') && responseData['tokens'] != null && responseData['tokens']['accessToken'] != null) {
          accessToken = responseData['tokens']['accessToken'];
        } else if (data.containsKey('token')) {
          accessToken = data['token'];
        } else if (data.containsKey('accessToken')) {
          accessToken = data['accessToken'];
        }

        if (accessToken != null) {
          
          await Storage.saveToken(accessToken);      
          emit(LoginSuccess()); 
        } else {
          emit(LoginError(errorMessage: "Không tìm thấy Token từ server"));
        }
      } else {
        emit(LoginError(errorMessage: "Sai email hoặc mật khẩu"));
      }
    } catch (e) {
      emit(LoginError(errorMessage: "Lỗi kết nối. Vui lòng thử lại."));
    }
  }
}