import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:groccery_app/admin/services/database.dart';

final databaseProvider = Provider<DatabaseMethods>((ref) {
  return DatabaseMethods(
    firestore: FirebaseFirestore.instance,
  );
});
