import 'package:flutter/material.dart';
import 'package:thang/home.dart';
import 'package:thang/signup.dart';
import 'package:thang/HomeScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),

    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool _showPass = false;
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
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 100),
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
              Text("Login", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                child: Text("Enter your emails and password", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                child: TextField(
                  controller: _emailController,
                  onChanged: (text) {
                    setState(() {}); 
                    },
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
                obscureText: !_showPass,
                controller: _passwordController,
                onChanged: (text) {
                    setState(() {}); 
                    },
                decoration: InputDecoration(
                  labelText: "Password",
                  errorText: _passwordInvalid ? _passwordErr : null,
                  errorMaxLines: 3,
                  labelStyle: TextStyle(fontSize: 15),
                  border: OutlineInputBorder(),
                  suffixIcon: TextButton(
                  onPressed: onShowPasswordClicked,
                  child:
                     _showPass ? Image.asset("assets/images/show.png", width: 26, height: 26, fit: BoxFit.contain) : Image.asset("assets/images/hide.png", width: 26, height: 26, fit: BoxFit.contain),
      ),
      
    ),
  ),
),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                child: Container(
                  alignment: Alignment.centerRight,
                  child: Text("Forgot Password?", style: TextStyle(fontSize: 15, color: Colors.blue), textAlign: TextAlign.end),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50 ,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  CheckValid()  ? Colors.green : Colors.grey,
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    ),
                    onPressed: onSignInClicked,
                    child: Text("Log In", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 200),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text("Don't have an account?", style: TextStyle(fontSize: 15, color: Colors.black), textAlign: TextAlign.end),
                    GestureDetector(
                      onTap: onSignupClicked,
                      child: Text(
                        " Sign Up", 
                        style: TextStyle(
                          fontSize: 15, 
                          color: Colors.blue), 
                        textAlign: TextAlign.end)
                    ),
                  ],
                  ),
              ),
            ],
          ),
        )
      );
   }

  void onShowPasswordClicked(){
    setState(() {
      _showPass = !_showPass;
    });
  }

  void onSignupClicked(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => Signup()));
  }
  bool CheckValid(){
      if  (_emailController.text.length < 12|| _emailController.text.contains("@gmail.com") == false){
        _emailInvalid = true;
      } else {
        _emailInvalid = false;
      }

      if (_passwordController.text.length < 6 || _passwordController.text.contains(RegExp(r'[A-Z]')) == false || _passwordController.text.contains(RegExp(r'[a-z]')) == false || _passwordController.text.contains(RegExp(r'[0-9]')) == false){
        _passwordInvalid = true;
      } else {
        _passwordInvalid = false;
      }
      return !_emailInvalid && !_passwordInvalid;
      
  }

   void onSignInClicked(){
    setState(() {
      if  (_emailController.text.length < 12|| _emailController.text.contains("@gmail.com") == false){
        _emailInvalid = true;
      } else {
        _emailInvalid = false;
      }

      if (_passwordController.text.length < 6 || _passwordController.text.contains(RegExp(r'[A-Z]')) == false || _passwordController.text.contains(RegExp(r'[a-z]')) == false || _passwordController.text.contains(RegExp(r'[0-9]')) == false){
        _passwordInvalid = true;
      } else {
        _passwordInvalid = false;
      }

      if (!_emailInvalid && !_passwordInvalid){
//        Navigator.push(context, MaterialPageRoute(builder:gotoHome));
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      }
    });
   }
   Widget gotoHome(BuildContext context){
    return HomeScreen();
   }
   Widget gotosignup(BuildContext context){
    return Signup();
   }
}