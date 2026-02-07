import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final adminOrderControllerProvider =
    Provider<AdminOrderController>((ref) {
  return AdminOrderController();
});

class AdminOrderController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    await firestore.collection("orders").doc(orderId).update({
      "orderStatus": status,
    });
  }

  Future<void> updatePaymentStatus({
    required String orderId,
    required String status,
  }) async {
    await firestore.collection("orders").doc(orderId).update({
      "paymentStatus": status,
    });
  }

  Future<void> completeOrder(String orderId) async {
    await firestore.collection("orders").doc(orderId).update({
      "orderStatus": "Completed",
    });
  }
}
