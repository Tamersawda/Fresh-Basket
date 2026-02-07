import 'package:flutter/material.dart';

class ProductTextfield extends StatelessWidget {
  const ProductTextfield(
    this.maxlines,
    {
    super.key,
    required this.text,
    required this.keyboardType,
    required this.controller,
  });
  final String text;
  final int maxlines;
  final TextInputType keyboardType;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxlines,
      keyboardType: keyboardType,
      controller: controller,
      style: TextStyle(color: Colors.white,fontSize: 20),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        hintText: text,
        hintStyle: TextStyle(color: Colors.grey),
        fillColor: Colors.grey,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
