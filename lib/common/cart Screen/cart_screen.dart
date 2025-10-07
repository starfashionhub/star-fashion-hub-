import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/orders/order_list_items.dart';
import 'package:try001/common/orders/order_screen.dart';
import 'package:try001/common/text/t_brand_title_with_verified_icon.dart';
import 'package:try001/common/widgets/Products/product_title_text.dart';
import 'package:try001/common/widgets/appbarforhomescreen.dart';
import 'package:try001/common/widgets/images/t_circuler_icon.dart';
import 'package:try001/common/widgets/images/t_round_image.dart';
import 'package:try001/common/widgets/product_cards/product_price_text.dart';
import 'package:try001/features/authentication/controllers/cartcontroller.dart';
import 'package:try001/features/authentication/controllers/order_controller.dart';
import 'package:try001/features/authentication/models/cart_model.dart';
import 'package:try001/features/authentication/models/order_model.dart';
import 'package:try001/utils/constants/image_strings.dart';
import 'package:try001/utils/constants/sizes.dart';
import 'package:try001/utils/constants/colors.dart';
import 'add_remove_button.dart';
import 'cart_item.dart';
import 'check_out_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    final CartController controller = Get.find<CartController>();

    return Scaffold(
      appBar: Sfhappbar(
        showBackArrow: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Tsize.defaultSpace),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.cartItems.isEmpty) {
            return const Center(child: Text("Your cart is empty"));
          }

          return RefreshIndicator(
            onRefresh: () async => await controller.getCartItems(),
            child: ListView.separated(
              shrinkWrap: true,
              separatorBuilder: (_, __) =>
              const SizedBox(height: Tsize.spaceBtwSections),
              itemCount: controller.cartItems.length,
              itemBuilder: (_, index) {
                final CartData item = controller.cartItems[index];
                final product = item.product;

                return Column(
                  children: [
                    CartItem(item: item),
                    if (showAddRemoveButtons)
                      const SizedBox(height: Tsize.spaceBtwItems),
                    if (showAddRemoveButtons)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const SizedBox(width: 70),
                              Obx(() => TProductquantityAddandRemove(
                                quantity: controller.quantities[item.productId] ?? item.quantity,
                                onIncrement: () => controller.incrementQuantity(item.productId),
                                onDecrement: () => controller.decrementQuantity(item.productId),
                              )),              ],
                          ),
                          TProductPriceText(price: product.discountPrice),

                        ],
                      ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            controller.cartItems.removeAt(index); // Remove from cart list
                            controller.quantities.remove(item.productId); // Also remove from quantity map
                            Get.snackbar("Removed", "${product.name} has been removed from cart",
                              backgroundColor: Colors.redAccent,
                              colorText: Colors.white,
                            );
                          },
                          child: const Text(
                            "Remove",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          );
        }),
      ),
      bottomNavigationBar: Obx(() {
        final total = controller.totalAmount;
        return Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: ElevatedButton(
            // Inside your onPressed checkout button:
            onPressed: () async {
              final cartCtrl = Get.find<CartController>();
              final orderCtrl = Get.find<OrderController>();

              final success = await orderCtrl.placeOrderFromCart(
                cartItems: cartCtrl.cartItems,
                paymentMethod: "COD",
                shippingAddress: "Ahmedabad, Gujarat",
              );

              if (success) {
                cartCtrl.cartItems.clear();
                Get.to(() => const OrderListItems());
              }
            },child: Text("Check out - Your Total is + $total"), ),
        );
      }),
    );
  }
}