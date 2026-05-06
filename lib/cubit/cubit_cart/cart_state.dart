import 'package:thang/models/models_cart.dart';

class CartState {
  final List<FoodCategory> foodCategories;
  final bool isFoodTypeExpanded;
  final List<FoodItem> cartItems;
  final bool isFoodItemsExpanded;
  final FoodCategory? selectedFoodCategory;
  final FoodItem? selectedFoodItem;

  CartState({
    required this.foodCategories,
    required this.isFoodTypeExpanded,
    required this.cartItems,
    required this.isFoodItemsExpanded,
    this.selectedFoodCategory,
    this.selectedFoodItem,
  });

  CartState copyWith({
    List<FoodCategory>? foodCategories,
    bool? isFoodTypeExpanded,
    List<FoodItem>? cartItems,
    bool? isFoodItemsExpanded,
    FoodCategory? selectedFoodCategory,
    FoodItem? selectedFoodItem,
  }) {
    return CartState(
      foodCategories: foodCategories ?? this.foodCategories,
      isFoodTypeExpanded: isFoodTypeExpanded ?? this.isFoodTypeExpanded,
      cartItems: cartItems ?? this.cartItems,
      isFoodItemsExpanded: isFoodItemsExpanded ?? this.isFoodItemsExpanded,
      selectedFoodCategory: selectedFoodCategory ?? this.selectedFoodCategory,
      selectedFoodItem: selectedFoodItem ?? this.selectedFoodItem,
    );
  }
}