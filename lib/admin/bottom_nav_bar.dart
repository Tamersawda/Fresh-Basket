import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:groccery_app/admin/pages/admin_dashboard_page.dart';
import 'package:groccery_app/admin/pages/admin_orders_page.dart';
import 'package:groccery_app/admin/pages/categories_overview.dart';
import 'package:groccery_app/admin/pages/products_overview.dart';
import 'package:groccery_app/user/utils/app_color.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    AdminDashboardPage(),
    ProductsOverview(),
    CategoriesOverview(),
    AdminOrdersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:  BottomNavyBar(
        selectedIndex: _currentIndex,
        backgroundColor: AppColor.mainTextColor,
        onItemSelected: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        animationDuration: const Duration(milliseconds: 300),
        curve: Curves.bounceInOut,
        iconSize: 30,
        spreadRadius: 5,
        items: <BottomNavyBarItem>[
          BottomNavyBarItem(
            icon: const Icon(Icons.dashboard_rounded),
            title: const Text('Dashboard', style: TextStyle(color: Colors.white),),
            activeColor: Colors.white,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.shopping_bag_rounded),
            title: const Text('Products'),
            activeColor: Colors.white,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.category_rounded),
            title: const Text('Categories'),
            activeColor: Colors.white,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: const Icon(Icons.receipt_long_rounded),
            title: const Text('Orders'),
            activeColor: Colors.white,
            inactiveColor: Colors.grey,
          ),
        ],
      ),
      body: _pages[_currentIndex],
    );
  }
}