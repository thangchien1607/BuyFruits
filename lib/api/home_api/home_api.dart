import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:thang/data/home_data/home_response.dart';

part 'home_api.g.dart';

@RestApi(baseUrl: "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1")
abstract class HomeApi {
  factory HomeApi(Dio dio, {String baseUrl}) = _HomeApi;

  @GET("/scan-service/scans")
  Future<HomeResponse> getHomeData(
    @Query("page") int page,
    @Query("limit") int limit,
    @Query("sortOrder") String sortOrder,
  );

}