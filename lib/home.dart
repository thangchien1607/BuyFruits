import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();  
}

class _HomePageState extends State<HomePage> {

  bool _love = false;
  bool _details = false;
  int _quantity = 1;
  bool _nutritions = false;
  bool _reviews = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                child: Stack(
                  children: [
                    Center(
                      child: Container(
                        width: double.infinity,
                        child: Image.asset( "assets/images/apple.png", fit: BoxFit.cover,),
                      ),
                    ),
                    Positioned(
                      top: 60,
                      left: 0,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    
                  ],
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget> [
                      Text("Natural Red Apple", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.favorite_border), // Truyền icon vào đây
                        color: _love ? Colors.red : Colors.black,                       // Màu của nút
                        iconSize: 30.0,                          // Kích thước nút
                        onPressed: onHeartPressed,                        // Hàm xử lý khi nút được nhấn
                      ),          
                    ],
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20,20),
                child: Text("1kg, Price", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20,20),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget> [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_quantity > 1) {
                                  _quantity--;
                                }
                              });
                            },
                            child: Text(
                              " - ", 
                              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: _quantity > 1 ? Colors.green : Colors.grey), // Đổi màu khi không thể giảm số lượng
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 236, 244, 251),
                              shape: BoxShape.rectangle,
                            ),
                            child: Center(child: Text(_quantity.toString(), style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
                          ),
                        ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_quantity < 5) {
                                  _quantity++;
                                }
                              });
                            },
                            child: Text(
                              " + ", 
                              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: _quantity < 5 ? Colors.green : Colors.grey), 
                            ),
                        ),
                         
                    ],
                    ),
                      Text("\$4.99", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget> [
                      Text("Product Details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: _details ? Icon(Icons.keyboard_arrow_down) : Icon(Icons.keyboard_arrow_right), // Truyền icon vào đây
                        color: Colors.black,                       // Màu của nút
                        iconSize: 30.0,                          // Kích thước nút
                        onPressed: onPressedDetails,                    // Hàm xử lý khi nút được nhấn
                      ),
                    ],
                  )
                ),
              ),
              if (_details)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Text("Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good For Your Heart. As Part Of A Healthful And Varied Diet."
                  , style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget> [
                      Text("Nutritions", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Text("100gr", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
                          IconButton(
                            icon: _nutritions ? Icon(Icons.keyboard_arrow_down) : Icon(Icons.keyboard_arrow_right), // Truyền icon vào đây
                            color: Colors.black,                       // Màu của nút
                            iconSize: 30.0,                          // Kích thước nút
                            onPressed: () {
                              setState(() {
                                _nutritions = !_nutritions;
                              });
                            },                    // Hàm xử lý khi nút được nhấn
                          ),
                        ],
                      ),
                    ],
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget> [
                      Text("Reviews", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ...List.generate(5, (index) => // Hiển thị 5 sao
                          Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 20.0,
                            
                            ),),

                          IconButton(
                            icon: _reviews ? Icon(Icons.keyboard_arrow_down) : Icon(Icons.keyboard_arrow_right), // Truyền icon vào đây
                            color: Colors.black,                       // Màu của nút
                            iconSize: 30.0,                          // Kích thước nút
                            onPressed: () {
                              setState(() {
                                _reviews = !_reviews;
                              });
                            },                    // Hàm xử lý khi nút được nhấn
                          ),
                        ],
                      ),
                    ],
                  )
                ),
              ),
              
            ]
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 60),
        child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                  ),
                  onPressed: () {},
                  child: Text("Add To Cart"),
                ),
              ),
      )
    );
  }
  void onHeartPressed() {
    setState(() {
      _love = !_love; // Đảo ngược trạng thái yêu thích
    });
  }
  void onPressedDetails() {
    setState(() {
      _details = !_details; // Đảo ngược trạng thái chi tiết
    });
  }
}