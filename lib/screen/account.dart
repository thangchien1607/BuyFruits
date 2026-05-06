import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thang/storage/storage.dart';
import 'package:thang/cubit/cubit_account/account_cubit.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {

  Widget _accountbuild(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green, size: 24),
              SizedBox(width: 20),
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
            ],
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountCubit, AccountState>(
      builder: (context, state) {
        return Scaffold(
          body: state.when(
            initial: () => _buildEmptyState(),
            loading: () => Center(child: CircularProgressIndicator()),
            loaded: (userId, username, email, displayName, profilePic) => 
              _buildAccountContent(username, email, displayName, profilePic),
            error: (message) => Center(child: Text("Lỗi: $message")),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Text("Không có dữ liệu người dùng"),
    );
  }

  Widget _buildAccountContent(String username, String email, String displayName, String profilePic) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 30, 20, 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 50, 0, 30),
            child: Row(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[200],
                  ),
                  child: CircleAvatar(
                    backgroundImage: profilePic.isNotEmpty
                        ? NetworkImage(profilePic)
                        : Image.asset('assets/images/carrot.png').image,
                    onBackgroundImageError: (exception, stackTrace) {
                      // Fallback to asset image
                    },
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              displayName.isNotEmpty ? displayName : username,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.edit, size: 16, color: Colors.green),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        email,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Colors.grey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Menu Items
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _accountbuild(Icons.shopping_bag_outlined, "Orders"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.person_outline, "My Details"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.location_on_outlined, "Delivery Address"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.credit_card, "Payment Methods"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.card_giftcard, "Promo Cod"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.notifications_outlined, "Notifications"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.help_outline, "Help"),
                  Divider(thickness: 0.5),
                  _accountbuild(Icons.info_outline, "About"),
                ],
              ),
            ),
          ),

          // Buttons at Bottom
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: onDeleteClicked,
                  child: Text("Delete",
                    style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500)),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey[300]!, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    backgroundColor: Colors.grey[100],
                  ),
                  onPressed: onLogoutClicked,
                  child: Text("Log Out",
                    style: TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.w500)),
                ),
              ),
            ],)
        ],
      ),
    );
  }

  void onDeleteClicked() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Delete Account"),
          content: Text("Bạn có chắc chắn muốn xóa tài khoản không?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void onLogoutClicked() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Log Out"),
          content: Text("Bạn có chắc chắn muốn đăng xuất không?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await Storage.clearToken();
                Navigator.pushNamedAndRemoveUntil(
                  context, 
                  '/login', 
                  (route) => false,
                );
              },
              child: Text("Log Out", style: TextStyle(color: Colors.green)),
            ),
          ],
        );
      },
    );
  }
}