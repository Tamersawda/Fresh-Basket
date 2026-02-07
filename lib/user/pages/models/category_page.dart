import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/user/pages/models/product_grid.dart';
import 'package:groccery_app/user/providers/product_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';

class CategoryPage extends ConsumerWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final selectedCategoryId = ref.watch(selectedCategoryProvider);

    return categoriesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text("Error: $err")),
      data: (snapshot) {
        final categories = snapshot.docs;

        if (categories.isNotEmpty && selectedCategoryId == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(selectedCategoryProvider.notifier).state =
                categories.first.id;
          });
        }

        return Column(
          children: [
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedCategoryId == cat.id;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected
                            ? AppColor.mainTextColor
                            : AppColor.mainContainerColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      onPressed: () {
                        ref.read(selectedCategoryProvider.notifier).state =
                            cat.id;
                      },
                      child: Text(
                        cat["categoryName"],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : AppColor.mainTextColor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: ProductGrid(),
            ),
          ],
        );
      },
    );
  }
}
