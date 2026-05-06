import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thang/screen/login.dart';
import 'package:thang/screen/signup.dart';
import 'package:thang/screen/home_screen.dart';
import 'package:thang/cubit/login_cubit/auth_cubit.dart';
import 'package:thang/cubit/cubit_home/home_loading_cubit.dart';
import 'package:thang/cubit/cubit_cart/cart_cubit.dart';
import 'package:thang/cubit/cubit_account/account_cubit.dart';
import 'package:thang/cubit/register_cubit/register_cubit.dart';
import 'package:thang/screen/splashscreen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: MaterialApp(
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/login': (context) => const LoginPage(),
          '/signup': (context) => BlocProvider(
                create: (context) => RegisterCubit(),
                child: const Signup(),
              ),
          '/home': (context) => MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => HomeLoadingCubit()), 
                  BlocProvider(create: (context) => CartCubit()),
                  BlocProvider(create: (context) => AccountCubit()),
                ],
                child: const HomeScreen(),
              )
        },
      ),
    );
  }
}