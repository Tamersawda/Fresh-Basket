import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom ,
      ),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 1, 14, 26),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buildIcon(Icons.home, 0),
          buildIcon(Icons.receipt_long, 1),
          buildIcon(Icons.shopping_cart_outlined, 2),
          buildIcon(Icons.person_outline, 3),
        ],
      ),
    );
  }

  Widget buildIcon(IconData icon, int index) {
    final isSelected = currentIndex == index;

    return IconButton(
      onPressed: () => onTap(index),
      icon: Icon(
        icon,
        size: 30,
        color: isSelected ? Colors.orange : Colors.white60,
      ),
    );
  }
}
