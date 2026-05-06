import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:thang/api/login_api/login_api.dart';
import 'package:thang/data/login_data/login_response.dart';
import 'package:thang/request_model/login_request.dart';
import 'package:thang/storage/storage.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {

  LoginResponse? loginResponse;

  AuthCubit() : super(const AuthState.initial());

  Future<void> login(String email, String password) async {
    emit(const AuthState.loading());
    try {
      final dio = Dio();
      dio.options.contentType = Headers.jsonContentType;
      final response =
          await LoginApi(dio).login(LoginRequest(email: email, password: password));
      
      loginResponse = response;
      
      await Storage.saveToken(response.data.tokens.accessToken);
      print("Login successful: ${response.toString()}");
      emit(AuthState.success(response.data.tokens.accessToken));

    } on DioException catch (e) {
      String errorMessage = "Lỗi kết nối. Vui lòng thử lại.";
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Hết thời gian kết nối. Kiểm tra internet.";
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Server không phản hồi. Thử lại sau.";
      } else if (e.message != null) {
        errorMessage = e.message!;
      }
      print("DioException: ${e.toString()}");
      emit(AuthState.error(errorMessage));
    } catch (e) {
      emit(AuthState.error("Lỗi: ${e.toString()}"));
    }
  }
}
