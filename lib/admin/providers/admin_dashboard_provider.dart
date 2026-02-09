import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final productsCountProvider = StreamProvider<int>((ref) {
  return FirebaseFirestore.instance
      .collection('products')
      .snapshots()
      .map((snap) => snap.docs.length);
});

final categoriesCountProvider = StreamProvider<int>((ref) {
  return FirebaseFirestore.instance
      .collection('categories')
      .snapshots()
      .map((snap) => snap.docs.length);
});

final ordersCountProvider = StreamProvider<int>((ref) {
  return FirebaseFirestore.instance
      .collection('orders')
      .snapshots()
      .map((snap) => snap.docs.length);
});

final usersCountProvider = StreamProvider<int>((ref) {
  return FirebaseFirestore.instance
      .collection('users')
      .snapshots()
      .map((snap) => snap.docs.length);
});
