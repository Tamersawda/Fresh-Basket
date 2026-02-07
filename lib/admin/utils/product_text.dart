import 'package:flutter/material.dart';

class ProductAddText extends StatelessWidget {
  const ProductAddText({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white
      )
    );
  }
}