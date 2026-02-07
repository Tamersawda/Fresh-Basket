import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:random_string/random_string.dart';
import '../providers/database_provider.dart';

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
    required String brand,
    required String price,
    required String description,
    required String categoryId,
    required String categoryName,
  }) async {
    String productId = randomAlphaNumeric(10);

    Reference storageRef =
        FirebaseStorage.instance.ref().child("productImages/$productId");

    UploadTask task = storageRef.putFile(image);
    TaskSnapshot snapshot = await task;

    String imageUrl = await snapshot.ref.getDownloadURL();

    Map<String, dynamic> productData = {
      "productId": productId,
      "productName": name,
      "brandName": brand,
      "productPrice": double.parse(price),
      "productDescription": description,
      "categoryId": categoryId,
      "categoryName": categoryName,
      "productImage": imageUrl,
    };

    await ref.read(databaseProvider).addProducts(productData);
  }
}
