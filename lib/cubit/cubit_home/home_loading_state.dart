import 'package:thang/data/home_data/item.dart';

class HomeLoadingState {
  final List<Item> items;
  final bool isLoading;

  HomeLoadingState({required this.items, required this.isLoading});

  factory HomeLoadingState.initial() {
    return HomeLoadingState(items: [], isLoading: true);
  }

  HomeLoadingState copyWith({List<Item>? items, bool? isLoading}) {
    return HomeLoadingState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );

  }

}