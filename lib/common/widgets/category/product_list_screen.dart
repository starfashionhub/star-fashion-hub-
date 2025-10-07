import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/widgets/product_cards/product_card_vertical.dart';
import 'package:try001/features/authentication/controllers/productscreencontroller.dart';

class ProductDetailList extends StatelessWidget {
  final int categoryId;

  const ProductDetailList({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.put(ProductController());

    // 🟡 Call fetch only once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchProducts(categoryId);
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return const Center(child: Text("No products found"));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: controller.products.length,
          itemBuilder: (_, index) {
            return TProductCard(product: controller.products[index]);
          },
        );
      }),
    );
  }
}