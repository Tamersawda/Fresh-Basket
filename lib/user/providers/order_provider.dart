import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart';

final selectedOrderStatusProvider = StateProvider<String>((ref) {
  return "Pending";
});

final userOrdersProvider = StreamProvider<QuerySnapshot>((ref) {
  final uid = FirebaseAuth.instance.currentUser!.uid;
  final status = ref.watch(selectedOrderStatusProvider);

  return FirebaseFirestore.instance
      .collection("orders")
      .where("userId", isEqualTo: uid)
      .where("orderStatus", isEqualTo: status)
      .orderBy("createdAt", descending: true)
      .snapshots();
});
