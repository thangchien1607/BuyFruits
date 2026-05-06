import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';

import 'package:thang/api/register_api/register_api.dart';
import 'package:thang/request_model/register_request.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState.initial());

  Future<void> register({
    required String username,
    required String email,
    required String firstName,
    required String lastName,
    required String password,
  }) async {
    emit(const RegisterState.loading());
    
    try {
      final dio = Dio();
      dio.options.contentType = Headers.jsonContentType;
      
      final request = RegisterRequest(
        username: username,
        email: email,
        firstName: firstName,
        lastName: lastName,
        password: password,
      );

      final response = await RegisterApi(dio).register(request);
      emit(RegisterState.success(response.message ?? "Đăng ký thành công!"));

    } on DioException catch (e) {
      String errorMessage = "Lỗi kết nối. Vui lòng thử lại.";
      
      if (e.response != null && e.response?.data != null && e.response?.data['message'] != null) {
        errorMessage = e.response?.data['message'];
      } else if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Hết thời gian kết nối. Kiểm tra internet.";
      }
      
      emit(RegisterState.error(errorMessage));
    } catch (e) {
      emit(RegisterState.error("Lỗi: ${e.toString()}"));
    }
  }
}