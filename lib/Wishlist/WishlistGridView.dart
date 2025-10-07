import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/features/authentication/controllers/wishlist_controller.dart';
import 'package:try001/common/widgets/product_cards/product_card_vertical.dart';
import 'package:try001/utils/converters/converters.dart';

class WishlistGridView extends StatelessWidget {
  const WishlistGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController wishlistController = Get.find<WishlistController>();

    return Obx(() {
      if (wishlistController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (wishlistController.wishlistItems.isEmpty) {
        return const Center(child: Text("आपकी Wishlist खाली है"));
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(8),
        itemCount: wishlistController.wishlistItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final item = wishlistController.wishlistItems[index];
          final product = convertToProduct(item);
          return TProductCard(product: product);
        },
      );
    });
  }
}