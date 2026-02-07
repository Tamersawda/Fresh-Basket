import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/legacy.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final categoriesProvider = StreamProvider<QuerySnapshot>((ref) {
  return ref.watch(firestoreProvider).collection("categories").snapshots();
});

final selectedCategoryProvider = StateProvider<String?>((ref) {
  return null;
});

final productsProvider = StreamProvider.autoDispose((ref) {
  final selectedCategoryId = ref.watch(selectedCategoryProvider);

  if (selectedCategoryId == null) {
    return const Stream.empty();
  }
  return ref
      .watch(firestoreProvider)
      .collection("products")
      .where("categoryId", isEqualTo: selectedCategoryId)
      .snapshots();
});
