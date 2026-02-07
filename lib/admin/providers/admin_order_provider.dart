import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final adminOrdersProvider =
    StreamProvider<QuerySnapshot>((ref) {
  return FirebaseFirestore.instance
      .collection("orders")
      .orderBy("createdAt", descending: true)
      .snapshots();
});
