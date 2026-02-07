import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/admin/providers/database_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';
import 'package:random_string/random_string.dart';

class AddNewCategories extends ConsumerStatefulWidget {
  const AddNewCategories({super.key});

  @override
  ConsumerState<AddNewCategories> createState() => _AddNewCategoriesState();
}

class _AddNewCategoriesState extends ConsumerState<AddNewCategories> {
  final TextEditingController categoryNameController =
      TextEditingController();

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

  Future<void> uploadCategory() async {
    if (categoryNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter category name")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    String categoryId = randomAlphaNumeric(10);

    Map<String, dynamic> categoryData = {
      "categoryId": categoryId,
      "categoryName": categoryNameController.text.trim(),
    };

    await ref.read(databaseProvider).addCategory(categoryData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Category Added Successfully")),
    );

    Navigator.pop(context);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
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
              "Add New Category",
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
              height: MediaQuery.sizeOf(context).height * 0.60,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  TextFormField(
                    controller: categoryNameController,
                    decoration: customFieldDecoration("Category Name"),
                  ),

                  const SizedBox(height: 35),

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
                      onPressed: isLoading ? null : uploadCategory,
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text(
                              "Add Category",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColor.backgroundTextfieldColor,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
