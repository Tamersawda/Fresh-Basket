import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrderService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  OrderService({
    required this.firestore,
    required this.auth,
  });

  Future<void> placeOrder({
    required List<Map<String, dynamic>> cartItems,
    required Map<String, dynamic> address,
    required double totalAmount,
    required String paymentMethod,
    required String paymentStatus,
  }) async {
    final uid = auth.currentUser!.uid;

    await firestore.collection("orders").add({
      "userId": uid,
      "username": address["name"],
      "phone": address["phone"],
      "address":
          "${address["house"]}, ${address["street"]}, ${address["city"]} - ${address["pincode"]}",
      "items": cartItems,
      "totalAmount": totalAmount,
      "deliveryFee": 25,
      "finalAmount": totalAmount + 25,
      "paymentMethod": paymentMethod,
      "paymentStatus": paymentStatus,
      "orderStatus": "Pending",
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}
