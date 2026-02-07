import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart';

final cartProvider =
    StateNotifierProvider<CartNotifier, List<Map<String, dynamic>>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  CartNotifier() : super([]);

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String get userId => FirebaseAuth.instance.currentUser!.uid;

  int getQty(String productId) {
    final index = state.indexWhere((e) => e["productId"] == productId);
    if (index == -1) return 0;
    return state[index]["quantity"];
  }

  Future<void> increaseQty(Map<String, dynamic> product) async {
    final index = state.indexWhere(
      (e) => e["productId"] == product["productId"],
    );

    if (index == -1) {
      state = [...state, {...product, "quantity": 1}];
    } else {
      final updated = [...state];
      updated[index]["quantity"] += 1;
      state = updated;
    }

    await _firestore
        .collection("users")
        .doc(userId)
        .collection("cart")
        .doc(product["productId"])
        .set({
      ...product,
      "quantity": getQty(product["productId"]),
    });
  }

  Future<void> decreaseQty(String productId) async {
    final index = state.indexWhere((e) => e["productId"] == productId);

    if (index != -1) {
      final updated = [...state];

      if (updated[index]["quantity"] > 1) {
        updated[index]["quantity"] -= 1;

        await _firestore
            .collection("users")
            .doc(userId)
            .collection("cart")
            .doc(productId)
            .update({"quantity": updated[index]["quantity"]});
      } else {
        updated.removeAt(index);

        await _firestore
            .collection("users")
            .doc(userId)
            .collection("cart")
            .doc(productId)
            .delete();
      }

      state = updated;
    }
  }

  Future<void> loadCart() async {
    final snapshot = await _firestore
        .collection("users")
        .doc(userId)
        .collection("cart")
        .get();

    state = snapshot.docs.map((e) => e.data()).toList();
  }

  Future<void> clearCart() async {
    final snapshot = await _firestore
        .collection("users")
        .doc(userId)
        .collection("cart")
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }

    state = [];
  }
}
