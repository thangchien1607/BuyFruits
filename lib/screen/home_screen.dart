import 'package:flutter/material.dart';
import 'package:thang/screen/account.dart';
import 'package:thang/screen/explore.dart';
import 'package:thang/screen/home.dart';
import 'package:thang/cubit/cubit_home/home_loading_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thang/cubit/cubit_home/home_loading_state.dart';
import 'package:thang/screen/cart.dart';
import 'package:thang/cubit/cubit_account/account_cubit.dart';
import 'package:thang/cubit/login_cubit/auth_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();  
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // context.read<HomeLoadingCubit>().getListData();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   // final authCubit = context.read<AuthCubit>();
    //   // if (authCubit.loginResponse != null) {
    //   //   context.read<AccountCubit>().loadUserData(authCubit.loginResponse!);
    //   // }
    //   final accountCubit = context.read<AccountCubit>();
    //   final authCubit = context.read<AuthCubit>();
    //   accountCubit.reset();
    //   if (authCubit.loginResponse != null) {
    //     accountCubit.loadUserData(authCubit.loginResponse!);
    //   }
    // });
    context.read<HomeLoadingCubit>().getListData();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AccountCubit>().getUserInfo();
    });


  }
  Widget _buildApiProductCard(String imageUrl, String name, String subText, String price) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.0),
      ),
      child: Container(
        height: 200,
        width: 160,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
              },
              child: Center(
                child: SizedBox(
                  height: 80,
                  width: 100,
                  child: Image.network(
                    imageUrl, 
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                  ),
                ),
              ),
            ),
            Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(subText, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w300)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                const Icon(Icons.add_box, color: Colors.green, size: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildProductCard(String imagePath, String name, String subText, String price) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.0),
      ),
      child: Container(
        height: 200,
        width: 160,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
              },
              child: Center(
                child: SizedBox(
                  height: 80,
                  width: 100,
                  child: Image.asset(imagePath, fit: BoxFit.contain),
                ),
              ),
            ),
            Text(name, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(subText, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w300)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                Icon(Icons.add_box, color: Colors.green, size: 30, fontWeight: FontWeight.bold),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildtrangchu() {
      return BlocBuilder<HomeLoadingCubit, HomeLoadingState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
                color: Colors.white,
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 50, 0, 30),
                    child: Center(
                      child: Container(
                        height: 100,
                        width: 100,
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                        child: Image.asset("assets/images/carrot.png", fit: BoxFit.cover),
                      ),
                    ),
                  ),
          
                  Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey,),
                      SizedBox(width: 10,),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Search Store",
                            hintText: "Search Store",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Scan Results", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                      GestureDetector(
                        onTap: (){},
                        child: const Text("See All", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.orange),),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  
                  state.items.isEmpty 
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text("Bạn chưa có dữ liệu scan nào.", style: TextStyle(color: Colors.grey)),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: state.items.map((item) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: _buildApiProductCard(
                                item.imageUrl,  
                                item.label,    
                                "Scan: ${item.key.length > 5 ? item.key.substring(0, 5) : item.key}",
                                "Xem chi tiết",  
                              ),
                            );
                          }).toList(),
                        ),
                      ),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Exclusive Offer", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                      GestureDetector(
                        onTap: (){},
                        child: Text("See All", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.orange),),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                  
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildProductCard("assets/images/banana.jpg", "Organic Banana", "7pcs, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/apple.png", "Red Apple", "1kg, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/banana.jpg", "Fresh Banana", "5pcs, Priceg", "\$4.99"), 
                      ],
                    ),
                  ),
          
                  SizedBox(height: 30,),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Best Selling", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                      GestureDetector(
                        onTap: (){},
                        child: Text("See All", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.orange),),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildProductCard("assets/images/bellpepper.jpg", "Bell Pepper Red", "1kG, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/ginger.jpg", "Ginger", "250gm, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/bellpepper.jpg", "Fresh Avocado", "3pcs, Priceg", "\$4.50"), 
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 30,),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Groceries", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                      GestureDetector(
                        onTap: (){},
                        child: Text("See All", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.orange),),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Card(
                          color: Colors.orange,
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Container(
                            height: 100,
                            width: 250,
                            child: 
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset("assets/images/pulses.jpg", fit: BoxFit.cover, height: 80, width: 80),
                                  Text("Pulses", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), textAlign: TextAlign.center,),
                                ],
                              ),
                            
                          ),
                        ),
                        SizedBox(height: 15,),
                        Card(
                          color: Colors.orange,
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Container(
                            height: 100,
                            width: 250,
                            child: 
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset("assets/images/rice.jpg", fit: BoxFit.cover, height: 80, width: 80),
                                  Text("Rice", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), textAlign: TextAlign.center,),
                                ],
                              ),
                            
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 15,),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildProductCard("assets/images/beefbone.jpg", "Beef Bone", "1kG, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/chicken.jpg", "Broiler Chicken", "1kG, Priceg", "\$4.99"),
                        SizedBox(width: 15),
                        _buildProductCard("assets/images/carrot.png", "Fresh Garlic", "200gm, Priceg", "\$3.99"), 
                      ],
                    ),
                  ),
                  SizedBox(height: 30,),
                ],
              ),
            ),
          );
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> danhSachCacTrang = [
      _buildtrangchu(),
      const Explore(),
      const Cart(),
      const Center(child: Text("Trang Favorite")),
      const Account(),  
    ];
    return Scaffold(
      body: danhSachCacTrang[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }

}