import 'package:flutter/material.dart';
import 'package:thang/main.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  Widget _buildExploreCard(String imagePath, String title, Color color) {
    return Card(
      color: color,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Container(
        height: 200,
        width: 160, // Kích thước chuẩn để vuốt ngang trên điện thoại
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 80, fit: BoxFit.cover),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Find Products", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  labelText: "Search Store",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  _buildExploreCard("assets/images/apple.png", "Frash Fruits & Vegetables", Colors.greenAccent),
                  SizedBox(width: 16),
                  _buildExploreCard("assets/images/apple.png", "Cooking oil & Ghee", Colors.orangeAccent),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  _buildExploreCard("assets/images/apple.png", "Meat & Fish", Colors.redAccent),
                  SizedBox(width: 16),
                  _buildExploreCard("assets/images/apple.png", "Bakery & Snacks", Colors.purpleAccent),
                ],
              )
            ],
          ),
        ),
      )

    );
    }
}