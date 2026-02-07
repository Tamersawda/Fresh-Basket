import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  final FirebaseFirestore firestore;

  DatabaseMethods({required this.firestore});

  Future<void> addCategory(Map<String, dynamic> categoryData) async {
    await firestore
        .collection("categories")
        .doc(categoryData["categoryId"])
        .set(categoryData);
  }

  Future<void> addProducts(Map<String, dynamic> productData) async {
    await firestore
        .collection("products")
        .doc(productData["productId"])
        .set(productData);
  }
}
