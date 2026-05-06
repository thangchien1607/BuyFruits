import 'package:thang/cubit/cubit_home/home_loading_state.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:thang/api/home_api/home_api.dart';
import 'package:thang/storage/storage.dart';

class HomeLoadingCubit extends Cubit<HomeLoadingState> {
  HomeLoadingCubit() : super(HomeLoadingState.initial());

  Future<void> getListData () async {
    emit(state.copyWith(isLoading: true));
    try {
      final token = await Storage.getToken();
      if (token != null) {
        final dio = Dio();
        dio.options.contentType = Headers.jsonContentType;
        dio.options.headers = {'Authorization': 'Bearer $token'};
        
        final response = await HomeApi(dio).getHomeData( 1, 10,"desc");
        
        print("✅ Đã kết nối thành công API");
        print("📦 Response data type: ${response.runtimeType}");
        print("📦 Response data: $response");       
        emit(state.copyWith(items: response.data.data, isLoading: false));
        return;
      }
      else {
        print("Không tìm thấy Token. Vui lòng đăng nhập lại.");
        emit(state.copyWith(isLoading: false));
        }
    } catch (e) {
      print("Không thể kết nối với api. Lỗi chi tiết: $e");
      emit( state.copyWith(items: [], isLoading: false  ));
    }
  }
}
