import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/widgets/product_cards/product_card_vertical.dart';
import 'package:try001/features/authentication/controllers/home_controller.dart';
import 'package:try001/features/authentication/models/product_model.dart';

class TProductGridView extends StatelessWidget {
  const TProductGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.products.isEmpty) {
        return const Center(child: Text("No products available"));
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(8),
        itemCount: controller.products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final product = controller.products[index];
          return TProductCard(product: product);
        },
      );
    });
  }
}