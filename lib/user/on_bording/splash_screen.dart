import 'dart:async';
import 'package:flutter/material.dart';
import 'package:groccery_app/user/authentication/auth_layout.dart';
import 'package:groccery_app/user/utils/app_color.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
     Timer(
      Duration(seconds: 4), () {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AuthLayout(),));
      }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: Colors.white,
  body: Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,           // important
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Lottie.asset(
          'assets/cart.json',
          width: 200,
          height: 200,
        ),
        Text(
          'Fresh Basket',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: AppColor.mainTextColor,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    ),
  ),
);
  }
}