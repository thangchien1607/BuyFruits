import 'package:flutter/material.dart';
import 'package:thang/main.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});
  
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  bool _showPassword = false;
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  var _emailErr = "Vui lòng nhập đúng định dạng email";
  var _passwordErr = "Vui lòng nhập mật khẩu có ít nhất 6 kí tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số";

  var _emailInvalid = false;
  var _passwordInvalid = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
        constraints: BoxConstraints.expand(),
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 50),
              child: Center(
                child: Container(
                  height: 100,
                  width: 100,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Image.asset("assets/images/carrot.png", fit: BoxFit.cover),
                ),
              ),
            ),
            Text("Sign Up", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
              child: Text("Enter your credentials to continue", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                style: TextStyle(fontSize: 15),
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  labelStyle:
                    TextStyle(fontSize: 15),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                style: TextStyle(fontSize: 15),
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  errorText: _emailInvalid ? _emailErr : null,
                  labelStyle:
                    TextStyle(fontSize: 15),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                style: TextStyle(fontSize: 15),
                obscureText: !_showPassword,
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  errorText: _passwordInvalid ? _passwordErr : null,
                  errorMaxLines: 3,
                  labelStyle: TextStyle(fontSize: 15),
                  border: OutlineInputBorder(),
                  suffixIcon: TextButton(
                  onPressed: onShowPasswordClicked,
                  child:
                     _showPassword ? Image.asset("assets/images/show.png", width: 26, height: 26, fit: BoxFit.contain) : Image.asset("assets/images/hide.jpg", width: 26, height: 26, fit: BoxFit.contain),
      ),
      
    ),
  ),
),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 50),
              child: Wrap(
                runSpacing: 5,
                children: <Widget>[
                  Text("By continuing you agree to our ", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
                  GestureDetector(
                    onTap: () {
                      // Handle Terms of Service tap
                    },
                    child: Text(
                      "Terms of Service",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.blue),
                    ),
                  ),
                  Text("and ", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
                  GestureDetector(
                    onTap: () {
                      // Handle Privacy Policy tap
                    },
                    child: Text(
                      "Privacy Policy",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Colors.blue),
                    ),
                  )
                ]
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: SizedBox(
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
                  child: Text("Sign Up", style: TextStyle(fontSize: 15, color: Colors.white)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 150),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text("Already have an account?", style: TextStyle(fontSize: 15, color: Colors.black), textAlign: TextAlign.end),
                  GestureDetector(
                    onTap: () => onLoginReturnClicked(context),
                    child: Text(
                      " Log In", 
                      style: TextStyle(
                        fontSize: 15, 
                        color: Colors.blue), 
                      textAlign: TextAlign.end)
                  )
                ]
              ),
            )
            
          ],
        ), 
      ), 
    );
  }

  void onShowPasswordClicked(){
    setState(() {
      _showPassword = !_showPassword;
    });
  }
  void onLoginReturnClicked(BuildContext context){
    Navigator.pop( context);
  }
  bool CheckValid(){
    setState(() {
      if (_emailController.text.length < 12 || _emailController.text.contains("@gmail.com") == false){
        _emailInvalid = true;
      } else {
        _emailInvalid = false;
      }
      if (_passwordController.text.length < 6|| _passwordController.text.contains(RegExp(r'[A-Z]')) == false || _passwordController.text.contains(RegExp(r'[a-z]')) == false || _passwordController.text.contains(RegExp(r'[0-9]')) == false){
        _passwordInvalid = true;
      } else {
        _passwordInvalid = false;
      }
    });
    return !_emailInvalid && !_passwordInvalid;
  }
  void onSignupClicked(){
    setState(() {
      if (_emailController.text.length < 12 || _emailController.text.contains("@gmail.com") == false){
        _emailInvalid = true;
      } else {
        _emailInvalid = false;
      }
      if (_passwordController.text.length < 6|| _passwordController.text.contains(RegExp(r'[A-Z]')) == false || _passwordController.text.contains(RegExp(r'[a-z]')) == false || _passwordController.text.contains(RegExp(r'[0-9]')) == false){
        _passwordInvalid = true;
      } else {
        _passwordInvalid = false;
      }
      if (!_emailInvalid && !_passwordInvalid){
        Navigator.pop(context);
      }
    });
  }

  Widget gotoLogin(BuildContext context){
    return MyApp();
  }

}