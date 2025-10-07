import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';
import '../../../features/authentication/controllers/order_controller.dart';

class OrderListItems extends StatefulWidget {
  const OrderListItems({super.key});

  @override
  State<OrderListItems> createState() => _OrderListItemsState();
}

class _OrderListItemsState extends State<OrderListItems> {
  final orderController = Get.find<OrderController>(); // ✅ Same instance

  @override
  void initState() {
    super.initState();

    // ✅ Optional: Check if navigation came from checkout
    final fromCheckout = Get.arguments?["fromCheckout"] ?? false;

    // ✅ Only fetch if not coming from checkout and list is empty
    if (!fromCheckout && orderController.orderList.isEmpty) {
      orderController.fetchOrders();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
      ),
      body: Obx(() {
        if (orderController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (orderController.orderList.isEmpty) {
          return const Center(child: Text("No orders found"));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          itemCount: orderController.orderList.length,
          separatorBuilder: (_, __) => const SizedBox(height: Tsize.spaceBtwItems),
          itemBuilder: (_, index) {
            final orderData = orderController.orderList[index];

            return TRoundedContainer(
              showBorder: true,
              padding: const EdgeInsets.all(Tsize.md),
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Tcolors.dark
                  : Tcolors.light,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🗓 Order Status + Created Date
                  Row(
                    children: [
                      const Icon(Icons.local_shipping),
                      const SizedBox(width: Tsize.spaceBtwItems),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              orderData.status.capitalize ?? "Pending",
                              style: Theme.of(context).textTheme.bodyLarge!.apply(
                                color: Tcolors.primarycolor,
                                fontWeightDelta: 1,
                              ),
                            ),
                            Text(
                              DateFormat('yyyy-MM-dd').format(
                                DateTime.parse(orderData.createdAt),
                              ),
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: Tsize.spaceBtwItems),

                  /// 🆔 Order ID + Address
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(Icons.tag),
                            const SizedBox(width: Tsize.spaceBtwItems),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Order ID",
                                      style: Theme.of(context).textTheme.bodyLarge!.apply(
                                        color: Tcolors.primarycolor,
                                        fontWeightDelta: 1,
                                      )),
                                  Text("[${orderData.id}]",
                                      style: Theme.of(context).textTheme.headlineSmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(Icons.location_on),
                            const SizedBox(width: Tsize.spaceBtwItems),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Ship To",
                                      style: Theme.of(context).textTheme.bodyLarge!.apply(
                                        color: Tcolors.primarycolor,
                                        fontWeightDelta: 1,
                                      )),
                                  Text(orderData.shippingAddress,
                                      style: Theme.of(context).textTheme.headlineSmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: Tsize.spaceBtwItems),

                  /// 🛍️ Items inside the order
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(orderData.items.length, (i) {
                      final item = orderData.items[i];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.shopping_bag),
                            const SizedBox(width: Tsize.spaceBtwItems),
                            Expanded(
                              child: Text(
                                "${item.product?.name ?? "Product #${item.productId}"} x${item.quantity}  ₹${item.price}",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}