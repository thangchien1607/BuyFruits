import 'package:flutter/material.dart';
import 'package:thang/main.dart';
class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {

  Widget _buildAccountInfo(String title, String value) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(20, 50, 20, 30),
        child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.green, size: 40),
                  Text("Order", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            ],
          ),
          SizedBox(
            width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CheckValid() ? Colors.green : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: onSignupClicked,
                  child: Text("Log Out", style: TextStyle(fontSize: 15, color: Colors.white)),
                ),
          ),
        ],
      ),
      ),
    );
  }
  void onSignupClicked() {
    // Handle sign up logic here
  }
  bool CheckValid() {
    // Implement your validation logic here
    return true; // Return true if valid, false otherwise
  }

}