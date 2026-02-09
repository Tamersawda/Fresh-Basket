import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../utils/show_snack_bar.dart';

class FirebaseAuthServices {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  FirebaseAuthServices({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
  })  : _auth = auth,
        _firestore = firestore;

  Stream<User?> get authState => _auth.authStateChanges();

  Future<void> signUpWithEmail({
  required String name,
  required String email,
  required String password,
  required BuildContext context,
}) async {
  try {
    UserCredential userCredential =
        await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _firestore
        .collection("users")
        .doc(userCredential.user!.uid)
        .set({
      "name": name,
      "email": email,
      "uid": userCredential.user!.uid,
      "role": "user",   // default role
      "createdAt": FieldValue.serverTimestamp(),
    });

    showSnackBar(context, "Account created successfully!");
  } on FirebaseAuthException catch (e) {
    showSnackBar(context, e.message ?? "Signup failed");
  }
}


  Future<void> loginWithEmail({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      showSnackBar(context, "Logged in successfully!");
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message ?? "Login failed");
    }
  }

  Future<void> signOut(BuildContext context) async {
    await _auth.signOut();
    showSnackBar(context, "Logged out successfully!");
  }
}
