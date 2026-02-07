import 'package:flutter/material.dart';
import 'package:groccery_app/user/on_bording/bottom_nav/custom_bottom_nav_bar.dart';
import 'package:groccery_app/user/pages/cart_page.dart';
import 'package:groccery_app/user/pages/home_page.dart';
import 'package:groccery_app/user/pages/order_page.dart';
import 'package:groccery_app/user/pages/profile_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomePage(),
      const MyOrders(),
      const CartPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
