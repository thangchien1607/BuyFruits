import 'package:dio/dio.dart';
import 'package:thang/request_model/login_request.dart';
import 'package:retrofit/retrofit.dart';
import 'package:thang/data/login_data/login_response.dart';

part 'login_api.g.dart';

@RestApi(baseUrl: "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1")
abstract class LoginApi {
  factory LoginApi(Dio dio, {String baseUrl}) = _LoginApi;

  @POST("/auth-service/login")
  Future<LoginResponse> login(@Body() LoginRequest request);

}