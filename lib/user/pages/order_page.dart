import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/user/pages/models/user_order_detail_page.dart';
import 'package:groccery_app/user/providers/order_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';

class MyOrders extends ConsumerWidget {
  const MyOrders({super.key});

  Color statusColor(String status) {
    switch (status) {
      case "Completed":
        return Colors.green;
      case "Processing":
        return Colors.orange;
      case "Out for Delivery":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  Color paymentColor(String status) {
    return status == "Paid" ? Colors.green : Colors.red;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedStatus = ref.watch(selectedOrderStatusProvider);
    final ordersAsync = ref.watch(userOrdersProvider);

    final categories = ["Pending Orders", "Completed Orders"];

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    const Text(
                      "My\nOrders",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: AppColor.mainTextColor,
                      ),
                    ),
            
                    const SizedBox(height: 20),
            
                    SizedBox(
                      height: 45,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final isSelected =
                              (index == 0 && selectedStatus == "Pending") ||
                                  (index == 1 &&
                                      selectedStatus == "Completed");
            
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
                                ref
                                    .read(
                                        selectedOrderStatusProvider.notifier)
                                    .state = index == 0
                                        ? "Pending"
                                        : "Completed";
                              },
                              child: Text(
                                categories[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : AppColor.mainTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            
                    const SizedBox(height: 25),
            
                    Expanded(
                      child: ordersAsync.when(
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (err, _) =>
                            Center(child: Text("Error: $err")),
                        data: (snapshot) {
                          if (snapshot.docs.isEmpty) {
                            return Center(
                              child: Text(
                                "No $selectedStatus Orders Found",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }
            
                          return ListView.builder(
                            itemCount: snapshot.docs.length,
                            itemBuilder: (context, index) {
                              final orderDoc = snapshot.docs[index];
                              final order =
                                  orderDoc.data() as Map<String, dynamic>;
            
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => UserOrderDetailPage(
                                        orderId: orderDoc.id,
                                        orderData: order,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin:
                                      const EdgeInsets.only(bottom: 15),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius:
                                        BorderRadius.circular(18),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Order #${orderDoc.id.substring(0, 6)}",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
            
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: statusColor(
                                                      order["orderStatus"])
                                                  .withOpacity(0.15),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              order["orderStatus"],
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: statusColor(
                                                    order["orderStatus"]),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
            
                                      const SizedBox(height: 10),
            
                                      Text(
                                        order["address"],
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
            
                                      const SizedBox(height: 10),
            
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "₹${order["finalAmount"]}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.deepOrange,
                                            ),
                                          ),
            
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: paymentColor(
                                                      order["paymentStatus"])
                                                  .withOpacity(0.15),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              order["paymentStatus"],
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: paymentColor(
                                                    order["paymentStatus"]),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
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
}
