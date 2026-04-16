import 'package:bloc/bloc.dart';
import 'Cart_State.dart';
import 'package:thang/Models/Models_cart.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit()
      : super(CartState (
          foodCategories: [
            FoodCategory(
              name: "Fruit & Vegetable",
              emoji: "🥗",
              description:
                  "High In Vitamins (Especially Vitamin C And Folate), Dietary Fiber And Various Antioxidants. Support Immune Function, Aid Digestion, And Help Reduce Chronic-Disease Risk.",
              items: [
                FoodItem(id: "1", name: "Banana", emoji: "🍌", price: 2.99),
                FoodItem(id: "2", name: "Red Apple", emoji: "🍎", price: 4.99),
                FoodItem(id: "3", name: "Bell Pepper", emoji: "🫑", price: 1.99),
                FoodItem(id: "4", name: "Ginger", emoji: "🫚", price: 0.99),
              ],
            ),
            FoodCategory(
              name: "Meat & Fish",
              emoji: "🥩",
              description: "High quality protein, essential for muscle building.",
              items: [
                FoodItem(id: "5", name: "Beef Steak", emoji: "🥩", price: 12.99),
                FoodItem(id: "6", name: "Salmon", emoji: "🐟", price: 15.99),
              ],
            ),
            FoodCategory(
              name: "Dairy & Eggs",
              emoji: "🥚",
              description: "High quality protein, essential for muscle building.",
              items: [
                FoodItem(id: "5", name: "Beef Steak", emoji: "🥩", price: 12.99),
                FoodItem(id: "6", name: "Salmon", emoji: "🐟", price: 15.99),
              ],
            ),
            FoodCategory(
              name: "Oil",
              emoji: "🥩",
              description: "High quality protein, essential for muscle building.",
              items: [
                FoodItem(id: "5", name: "Beef Steak", emoji: "🥩", price: 12.99),
                FoodItem(id: "6", name: "Salmon", emoji: "🐟", price: 15.99),
              ],
            ),
            FoodCategory(
              name: "Bakery",
              emoji: "🍞",
              description: "High quality protein, essential for muscle building.",
              items: [
                FoodItem(id: "5", name: "Beef Steak", emoji: "🥩", price: 12.99),
                FoodItem(id: "6", name: "Salmon", emoji: "🐟", price: 15.99),
              ],
            ),
            FoodCategory(
              name: "Beverages",
              emoji: "�",
              description: "High quality protein, essential for muscle building.",
              items: [
                FoodItem(id: "5", name: "Beef Steak", emoji: "🥩", price: 12.99),
                FoodItem(id: "6", name: "Salmon", emoji: "🐟", price: 15.99),
              ],
            ),
          ],
          isFoodTypeExpanded: false,
          isFoodItemsExpanded: false,
          cartItems: [],
        ));

  void toggleCategoryExpansion() {
    emit(state.copyWith(
      isFoodTypeExpanded: !state.isFoodTypeExpanded,
      isFoodItemsExpanded: false, 
    ));
  }

  void selectCategory(FoodCategory category) {
    emit(state.copyWith(
      selectedFoodCategory: category,
      isFoodTypeExpanded: false, 
      isFoodItemsExpanded: false,
    ));
  }

  void toggleItemExpansion() {
    emit(state.copyWith(
      isFoodItemsExpanded: !state.isFoodItemsExpanded,
    ));
  }

  void addItemToCart(FoodItem item) {
    final currentCart = List<FoodItem>.from(state.cartItems);
    final existingIndex = currentCart.indexWhere((i) => i.id == item.id);

    if (existingIndex >= 0) {
      currentCart[existingIndex] = currentCart[existingIndex].copyWith(
        quantity: currentCart[existingIndex].quantity + 1,
      );
    } else {
      currentCart.add(item);
    }

    emit(state.copyWith(
      cartItems: currentCart,
      isFoodItemsExpanded: false, 
    ));
  }

  void updateItemQuantity(FoodItem item, int delta) {
    final currentCart = List<FoodItem>.from(state.cartItems);
    final index = currentCart.indexWhere((i) => i.id == item.id);

    if (index >= 0) {
      final newQuantity = currentCart[index].quantity + delta;
      if (newQuantity <= 0) {
        currentCart.removeAt(index); 
      } else {
        currentCart[index] = currentCart[index].copyWith(quantity: newQuantity);
      }
      emit(state.copyWith(cartItems: currentCart));
    }
  }
}