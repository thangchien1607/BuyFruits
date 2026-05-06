import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:thang/data/account_data/account_response.dart';

part 'account_api.g.dart';

@RestApi(baseUrl: "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1")
abstract class AccountApi {
  factory AccountApi(Dio dio, {String baseUrl}) = _AccountApi;

  @GET("/user-service/me")
  Future<AccountResponse> getUserInfo();
  
}