import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:thang/request_model/register_request.dart';
import 'package:thang/data/register_data/register_response.dart'; 

part 'register_api.g.dart';

@RestApi(baseUrl: "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1")
abstract class RegisterApi {
  factory RegisterApi(Dio dio, {String baseUrl}) = _RegisterApi;

  @POST("/auth-service/register")
  Future<RegisterResponse> register(@Body() RegisterRequest request);
}