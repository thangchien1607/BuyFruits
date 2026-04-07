import 'package:thang/Home/Cubit/Cubit_Home/Home_Loading_State.dart';
import 'package:bloc/bloc.dart';

class HomeLoadingCubit extends Cubit<HomeLoadingState> {
  HomeLoadingCubit() : super(HomeLoadingState()){
    startLoading();
  }
  
  void startLoading() async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(isLoading: false));
  }
}
