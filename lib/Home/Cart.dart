import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thang/Home/Cubit/Cubit_Cart/Cart_Cubit.dart';
import 'package:thang/Home/Cubit/Cubit_Cart/Cart_State.dart';
import 'package:thang/Models/Models_cart.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  IconData _getIconForCategory(String categoryName) {
    switch (categoryName) {
      case "Fruit & Vegetable":
        return Icons.apple;
      case "Meat & Fish":
        return Icons.set_meal;
      case "Dairy & Eggs":
        return Icons.egg;
      case "Oil":
        return Icons.water_drop;
      case "Bakery":
        return Icons.bakery_dining;
      case "Beverages":
        return Icons.local_drink;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        Map<String, List<FoodItem>> groupedCartItems = {};
        for (var item in state.cartItems) {
          String categoryName = "Other";
          for (var cat in state.foodCategories) {
            if (cat.items.any((i) => i.id == item.id)) {
              categoryName = cat.name;
              break;
            }
          }
          if (!groupedCartItems.containsKey(categoryName)) {
            groupedCartItems[categoryName] = [];
          }
          groupedCartItems[categoryName]!.add(item);
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text("My Cart", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.green.shade500, 
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () => context.read<CartCubit>().toggleCategoryExpansion(),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Food Type",
                                    style: TextStyle( fontSize: 15, color: Colors.white)),
                                const SizedBox(height: 4),
                                Text(
                                  state.selectedFoodCategory != null ? state.selectedFoodCategory!.name : "Select a category",
                                  style: const TextStyle(
                                      fontSize: 14, color: Colors.white),
                                ),
                              ],
                            ),
                            Icon(
                              state.isFoodTypeExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                      if (state.isFoodTypeExpanded)
                        Container(
                          margin: const EdgeInsets.only(top: 16.0),
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: Colors.green.shade600,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Column(
                            children: state.foodCategories
                                .map((category) => Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(_getIconForCategory(category.name), color: Colors.white),
                                              const SizedBox(width: 10),
                                              Text(category.name, style: const TextStyle(color: Colors.white, fontSize: 16)),
                                            ],
                                          ),
                                          ElevatedButton(
                                            onPressed: () => context.read<CartCubit>().selectCategory(category),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                            ),
                                            child: const Text("Select", style: TextStyle(color: Colors.green)),
                                          ),
                                        ],
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                    ],
                  ),
                ),
                if (state.selectedFoodCategory != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: 'Detail Information About ',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            children: [
                              TextSpan(
                                text: state.selectedFoodCategory!.name,
                                style: const TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          state.selectedFoodCategory!.description,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.5),
                        ),
                        const SizedBox(height: 20),
                        InkWell(
                          onTap: () => context.read<CartCubit>().toggleItemExpansion(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.green.shade500,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Select item", style: TextStyle(color: Colors.white)),
                                Icon(
                                  state.isFoodItemsExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (state.isFoodItemsExpanded)
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.all(12),
                            width: 250,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.green),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Column(
                              children: state.selectedFoodCategory!.items
                                  .map((item) => ListTile(
                                        contentPadding: EdgeInsets.zero,
                                        leading: Text(item.emoji, style: const TextStyle(fontSize: 24)),
                                        title: Text(item.name),
                                        onTap: (){ 
                                          context.read<CartCubit>().addItemToCart(item);
                                          context.read<CartCubit>().toggleItemExpansion();
                                        },
                                      ))
                                  .toList(),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: groupedCartItems.entries.map((entry) {
                      String category = entry.key;
                      List<FoodItem> items = entry.value;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12.0, top: 12.0),
                            child: Text(
                              category,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                          ),                          
                          ...items.map((item) => Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: Row(
                                  children: [
                                    Text(item.emoji, style: const TextStyle(fontSize: 40)),
                                    const SizedBox(width: 16),
                                    
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item.name,
                                              style: const TextStyle(
                                                  fontSize: 16, fontWeight: FontWeight.w500)),
                                          const SizedBox(height: 4),
                                          Text("\$${item.price}",
                                              style: TextStyle(
                                                  color: Colors.grey.shade400, fontSize: 14)),
                                        ],
                                      ),
                                    ),
                                    
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.remove, color: Colors.green),
                                          onPressed: () => context
                                              .read<CartCubit>()
                                              .updateItemQuantity(item, -1),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          decoration: BoxDecoration(
                                            border: Border.all(color: Colors.grey.shade300),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text("${item.quantity}",
                                              style: const TextStyle(fontSize: 16)),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.add, color: Colors.green),
                                          onPressed: () => context
                                              .read<CartCubit>()
                                              .updateItemQuantity(item, 1),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )),                             
                          if (entry.key != groupedCartItems.keys.last)
                            const Divider(color: Colors.green, thickness: 1),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 40), 
              ],
            ),
          ),
        );
      },
    );
  }
}