import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // THÊM DÒNG NÀY
import 'package:thang/Login/signup.dart';
import 'package:thang/Home/HomeScreen.dart';
import 'package:thang/Login/login.dart';
import 'package:thang/Login/Cubit/Login_cubit.dart'; // THÊM DÒNG NÀY

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/login': (context) => BlocProvider(
              create: (context) => LoginCubit(),
              child: const LoginPage(),
            ),
        '/signup': (context) => Signup(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}