import 'package:flutter/material.dart';
import 'package:try001/common/widgets/Products/Product_detail.dart';
import 'package:try001/common/widgets/category/product_list_screen.dart';
import 'package:try001/features/authentication/controllers/productdetailcontroller.dart';
import 'package:try001/features/authentication/models/product_model.dart';
import 'package:get/get.dart';

class TProductCard extends StatelessWidget {
  final ProductModel product;

  const TProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final ProductDetailController controller = Get.put(ProductDetailController());

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetail(productId: product.id!)),
      child: Card(
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.mainImage ?? '',
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const SizedBox(
                  height: 120,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                product.name ?? 'No Name',
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                product.discountPrice != null
                    ? "₹${product.discountPrice!.toStringAsFixed(0)}"
                    : "No Price",
                style: const TextStyle(color: Colors.green),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}