import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_provider.dart';

final userRoleProvider = FutureProvider<String?>((ref) async {
  final userAsync = ref.watch(authStateProvider);

  final user = userAsync.value;
  if (user == null) return null;

  final doc = await FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .get();

  return doc.data()?['role'] as String?;
});
