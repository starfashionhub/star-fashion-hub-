import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/cart%20Screen/check_out_screen.dart';
import 'package:try001/features/authentication/controllers/order_controller.dart';
import 'package:try001/features/authentication/models/order_model.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';
import '../widgets/appbarforhomescreen.dart';
import '../widgets/product_cards/rounded_container.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderData order = Get.arguments;

    return Scaffold(
      appBar: Sfhappbar(
        showBackArrow: true,
        title: Text("Order #${order.id}",
            style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Tsize.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Status: ${order.status}",
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: Tsize.spaceBtwItems),
            TRoundedContainer(
              padding: const EdgeInsets.all(Tsize.md),
              backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? Tcolors.black
                  : Tcolors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total: ₹${order.totalAmount}",
                      style: Theme.of(context).textTheme.titleMedium),
                  Text("Payment: ${order.paymentMethod}",
                      style: Theme.of(context).textTheme.bodyMedium),
                  Text("Shipping: ${order.shippingAddress}",
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: Tsize.spaceBtwSections),
            const Divider(),
            const SizedBox(height: Tsize.spaceBtwSections),
            Text("Order Items",
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Tsize.spaceBtwItems),
            Expanded(
              child: ListView.separated(
                itemCount: order.items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (_, index) {
                  final item = order.items[index];
                  final product = item.product;

                  return ListTile(
                    leading: product != null
                        ? Image.network(product.mainImage,
                        width: 40, height: 40)
                        : const Icon(Icons.shopping_bag),
                    title: Text(product?.name ?? "Product ${item.productId}"),
                    subtitle: Text("Qty: ${item.quantity}"),
                    trailing: Text("₹${item.price}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// ✅ Checkout button at the bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(Tsize.defaultSpace),
        child: ElevatedButton(
          onPressed: () {
            Get.to(CheckoutScreen());
            // 👉 Add your checkout logic here
            Get.snackbar("Checkout", "Proceeding to checkout...");
          },
          child: const Text("Checkout"),
        ),
      ),
    );
  }
}
