import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_storage/firebase_storage.dart';

final productUploadProvider =
    Provider<ProductUploadController>((ref) {
  return ProductUploadController(ref);
});

class ProductUploadController {
  final Ref ref;

  ProductUploadController(this.ref);

  Future<void> uploadProduct({
  required File image,
  required String name,
  required String price,
  required String grams,
  required String description,
  required String categoryId,
  required String categoryName,
}) async {
  final fileName = DateTime.now().millisecondsSinceEpoch.toString();

  final refStorage =
      FirebaseStorage.instance.ref().child('products/$fileName');

  await refStorage.putFile(image);

  final imageUrl = await refStorage.getDownloadURL();

  await FirebaseFirestore.instance.collection('products').add({
    "productName": name,
    "productPrice": price,
    "grams": grams,
    "productDescription": description,
    "productImage": imageUrl,
    "categoryId": categoryId,
    "categoryName": categoryName,
    "createdAt": Timestamp.now(),
  });
}


}