import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/admin/providers/product_upload_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';
import 'package:image_picker/image_picker.dart';

class AddNewProducts extends ConsumerStatefulWidget {
  const AddNewProducts({super.key});

  @override
  ConsumerState<AddNewProducts> createState() => _AddNewProductsState();
}

class _AddNewProductsState extends ConsumerState<AddNewProducts> {
  String? selectedCategoryId;
  String? selectedCategoryName;

  final TextEditingController productNameController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productDescriptionController =
      TextEditingController();
  final TextEditingController productGramsController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? _image;

  bool isLoading = false;

  InputDecoration customFieldDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: AppColor.secondaryTextColor,
        fontWeight: FontWeight.w500,
      ),
      filled: true,
      fillColor: AppColor.mainContainerColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: BorderSide.none,
      ),
    );
  }

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  Future<void> uploadProduct() async {
    if (_image == null ||
        productNameController.text.isEmpty ||
        productPriceController.text.isEmpty ||
        productGramsController.text.isEmpty ||
        productDescriptionController.text.isEmpty ||
        selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await ref.read(productUploadProvider).uploadProduct(
            image: _image!,
            name: productNameController.text.trim(),
            price: productPriceController.text.trim(),
            grams: productGramsController.text.trim(),
            description: productDescriptionController.text.trim(),
            categoryId: selectedCategoryId!,
            categoryName: selectedCategoryName!,
          );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product Added Successfully")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload Failed: $e")),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryStream =
        FirebaseFirestore.instance.collection("categories").snapshots();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 30,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Positioned(
            top: 30,
            left: 90,
            child: const Text(
              "Add New Product",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.sizeOf(context).height * 0.88,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: pickImage,
                      child: Container(
                        height: 160,
                        width: 160,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: _image == null
                            ? const Icon(
                                Icons.camera_alt_outlined,
                                size: 50,
                                color: Colors.grey,
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.file(
                                  _image!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    TextFormField(
                      controller: productNameController,
                      decoration: customFieldDecoration("Product Name"),
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: productPriceController,
                      keyboardType: TextInputType.number,
                      decoration: customFieldDecoration("Product Price"),
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: productGramsController,
                      keyboardType: TextInputType.text,
                      decoration: customFieldDecoration("Weight (grams)"),
                    ),
                    const SizedBox(height: 15),

                    StreamBuilder<QuerySnapshot>(
                      stream: categoryStream,
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final categories = snapshot.data!.docs;

                        return DropdownButtonFormField<String>(
                          value: selectedCategoryId,
                          hint: const Text("Select Category"),
                          items: categories.map((doc) {
                            return DropdownMenuItem<String>(
                              value: doc.id,
                              child: Text(doc["categoryName"]),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedCategoryId = value;
                              selectedCategoryName = categories
                                  .firstWhere((doc) => doc.id == value)[
                                      "categoryName"]
                                  .toString();
                            });
                          },
                          decoration: customFieldDecoration("Category"),
                        );
                      },
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: productDescriptionController,
                      maxLines: 4,
                      decoration: customFieldDecoration("Product Description"),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.mainTextColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        onPressed: isLoading ? null : uploadProduct,
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Add Product",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.mainContainerColor,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
