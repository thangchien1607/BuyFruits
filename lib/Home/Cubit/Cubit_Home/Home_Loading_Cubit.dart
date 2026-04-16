import 'package:flutter/material.dart';
import 'package:thang/Home/Cubit/Cubit_Home/Home_Loading_State.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:thang/Home/data/item.dart';
import 'package:thang/Home/data/list_data_response.dart';
import 'package:thang/storage/storage.dart';

class HomeLoadingCubit extends Cubit<HomeLoadingState> {
  HomeLoadingCubit() : super(HomeLoadingState.initial());

  final Dio dio = Dio();
  Future<void> getListData () async {
    emit(state.copyWith(isLoading: true));
    try {
      final token = await Storage.getToken();
      if (token != null) {
        final response = await dio.get(
          'https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/scan-service/scans?page=1&limit=10&sortOrder=desc',
          options: Options(
            headers: {'Authorization': 'Bearer $token'},
          ),
        );
        if (response.statusCode == 200) {
          ListDataResponse listDataResponse = ListDataResponse.fromJson(response.data);
          emit(state.copyWith(items: listDataResponse.items, isLoading: false));
          return;

        }
        emit(state.copyWith(isLoading: false));
      }
    } catch (e) {
      emit( state.copyWith(items: [], isLoading: false  ));
    }
  }
}
