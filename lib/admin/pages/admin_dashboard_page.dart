import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/admin/providers/admin_dashboard_provider.dart';
import 'package:groccery_app/user/providers/auth_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';
class AdminDashboardPage extends ConsumerWidget {
  const AdminDashboardPage({super.key});

  void showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            "Logout",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () async {
                Navigator.pop(context);
                await ref.read(authServiceProvider).signOut(context);
              },
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsCount = ref.watch(productsCountProvider);
    final categoriesCount = ref.watch(categoriesCountProvider);
    final ordersCount = ref.watch(ordersCountProvider);
    final usersCount = ref.watch(usersCountProvider);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Admin Dashboard",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            showLogoutDialog(context, ref);
                          },
                          icon: const Icon(Icons.logout_rounded),
                        )
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Manage products, categories & orders easily",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 25),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.85,
                      children: [
                        dashboardCard(
                          title: "Products",
                          value: productsCount.when(
                            data: (v) => v.toString(),
                            loading: () => "...",
                            error: (_, __) => "0",
                          ),
                          icon: Icons.shopping_bag_rounded,
                          color: Colors.deepOrange,
                        ),
                        dashboardCard(
                          title: "Categories",
                          value: categoriesCount.when(
                            data: (v) => v.toString(),
                            loading: () => "...",
                            error: (_, __) => "0",
                          ),
                          icon: Icons.category_rounded,
                          color: Colors.blue,
                        ),
                        dashboardCard(
                          title: "Orders",
                          value: ordersCount.when(
                            data: (v) => v.toString(),
                            loading: () => "...",
                            error: (_, __) => "0",
                          ),
                          icon: Icons.receipt_long_rounded,
                          color: Colors.green,
                        ),
                        dashboardCard(
                          title: "Users",
                          value: usersCount.when(
                            data: (v) => v.toString(),
                            loading: () => "...",
                            error: (_, __) => "0",
                          ),
                          icon: Icons.people_alt_rounded,
                          color: Colors.purple,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget dashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.grey.shade100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(
              icon,
              color: color,
              size: 26,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColor.mainTextColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColor.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
