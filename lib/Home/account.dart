import 'package:flutter/material.dart';
import 'package:thang/Login/login.dart';


class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {

  Widget _accountbuild (IconData icon, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.green, size: 40),
            Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
          ],
        ),
        Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
      ],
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
            children: [
              Container(
                height: 80,
                width: 80,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
                child: Image.asset("assets/images/carrot.png", fit: BoxFit.cover),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("John Doe", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("jin", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
            ],
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _accountbuild(Icons.account_circle, "Order"),
              _accountbuild(Icons.account_balance_wallet, "My Details"),
              _accountbuild(Icons.add_location_rounded, "Delivery Address"),
              _accountbuild(Icons.payment, "Payment Method"),
              _accountbuild(Icons.local_offer, "Promo Code"),
              _accountbuild(Icons.circle_notifications_outlined, "Notification"),
              _accountbuild(Icons.help_outline, "Help"),
              _accountbuild(Icons.info_outline, "About"),
            ],
          ),
        
          
          SizedBox(
            width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: onLogoutClicked,
                  child: Text("Log Out", style: TextStyle(fontSize: 15, color: Colors.white)),
                ),
          ),
        ],
      ),
      ),
    );
  }
  void onLogoutClicked() {
    Navigator.pushNamedAndRemoveUntil(
      context, 
      '/login', 
      (route) => false,
    );
  }


}