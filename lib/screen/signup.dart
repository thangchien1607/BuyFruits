import 'package:flutter/material.dart';
import 'package:thang/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thang/cubit/register_cubit/register_cubit.dart';
import 'package:thang/cubit/register_cubit/register_state.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool _showPassword = false;
  
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  var _emailErr = "Vui lòng nhập đúng định dạng email";
  var _passwordErr =
      "Vui lòng nhập mật khẩu có ít nhất 6 kí tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số";

  var _emailInvalid = false;
  var _passwordInvalid = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.green)
            );
            Navigator.pop(context);
          },
          error: (errorMessage) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(errorMessage, style: TextStyle(color: Colors.white)), backgroundColor: Colors.red)
            );
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
          constraints: BoxConstraints.expand(),
          color: Colors.white,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 60, 0, 50),
                  child: Center(
                    child: Container(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Image.asset(
                        "assets/images/carrot.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                  child: Text(
                    "Enter your credentials to continue",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: TextField(
                    style: TextStyle(fontSize: 15),
                    controller: _firstNameController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: "First Name",
                      labelStyle: TextStyle(fontSize: 15),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: TextField(
                    style: TextStyle(fontSize: 15),
                    controller: _lastNameController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: "Last Name",
                      labelStyle: TextStyle(fontSize: 15),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: TextField(
                    style: TextStyle(fontSize: 15),
                    controller: _usernameController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: "Username",
                      labelStyle: TextStyle(fontSize: 15),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: TextField(
                    style: TextStyle(fontSize: 15),
                    controller: _emailController,
                    onChanged: (text) {
                      setState(() {
                        _emailInvalid = text.isNotEmpty && !text.contains("@gmail.com");
                      });
                    },
                    decoration: InputDecoration(
                      labelText: "Email",
                      errorText: _emailInvalid ? _emailErr : null,
                      labelStyle: TextStyle(fontSize: 15),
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
                    onChanged: (text) {
                      setState(() {
                        _passwordInvalid = text.isNotEmpty && text.length < 6;
                      });
                    },
                    decoration: InputDecoration(
                      labelText: "Password",
                      errorText: _passwordInvalid ? _passwordErr : null,
                      errorMaxLines: 3,
                      labelStyle: TextStyle(fontSize: 15),
                      border: OutlineInputBorder(),
                      suffixIcon: TextButton(
                        onPressed: onShowPasswordClicked,
                        child: _showPassword
                            ? Image.asset(
                                "assets/images/show.png",
                                width: 26,
                                height: 26,
                                fit: BoxFit.contain,
                              )
                            : Image.asset(
                                "assets/images/hide.png",
                                width: 26,
                                height: 26,
                                fit: BoxFit.contain,
                              ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 50),
                  child: Wrap(
                    runSpacing: 5,
                    children: <Widget>[
                      Text(
                        "By continuing you agree to our ",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          "Terms of Service",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      Text(
                        "and ",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          "Privacy Policy",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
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
                      onPressed: CheckValid() ? onSignupClicked : null,
                      child: context.watch<RegisterCubit>().state.maybeWhen(
                        loading: () => const SizedBox(
                          height: 25, width: 25,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                        ),
                        orElse: () => const Text(
                          "Sign Up",
                          style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        "Already have an account?",
                        style: TextStyle(fontSize: 15, color: Colors.black),
                        textAlign: TextAlign.end,
                      ),
                      GestureDetector(
                        onTap: () => onLoginReturnClicked(context),
                        child: Text(
                          " Log In",
                          style: TextStyle(fontSize: 15, color: Colors.blue),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onShowPasswordClicked() {
    setState(() {
      _showPassword = !_showPassword;
    });
  }

  void onLoginReturnClicked(BuildContext context) {
    Navigator.pop(context);
  }

  bool CheckValid() {
    bool isFirstNameValid = _firstNameController.text.isNotEmpty;
    bool isLastNameValid = _lastNameController.text.isNotEmpty;
    bool isUsernameValid = _usernameController.text.isNotEmpty;
    bool isEmailValid =
        _emailController.text.length >= 12 && _emailController.text.contains("@gmail.com");

    bool isPasswordValid =
        _passwordController.text.length >= 6 &&
        _passwordController.text.contains(RegExp(r'[A-Z]')) &&
        _passwordController.text.contains(RegExp(r'[a-z]')) &&
        _passwordController.text.contains(RegExp(r'[0-9]'));

    return isFirstNameValid && isLastNameValid && isUsernameValid && isEmailValid && isPasswordValid;
  }

  void onSignupClicked() {
    context.read<RegisterCubit>().register(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  Widget gotoLogin(BuildContext context) {
    return MyApp();
  }
}