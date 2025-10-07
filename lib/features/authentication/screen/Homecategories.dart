import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/text/Vertical_text.dart';
import 'package:try001/common/widgets/Products/Product_detail.dart';
import 'package:try001/common/widgets/category/product_list_screen.dart';
import 'package:try001/features/authentication/controllers/home_controller.dart';

class Categories_by_name extends StatelessWidget {
  const Categories_by_name({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>(); // ✅ Existing instance

    return SizedBox(
      height: 140,
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.categories.isEmpty) {
          return const Center(child: Text("No categories found"));
        }

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length,
          itemBuilder: (_, index) {
            final category = controller.categories[index];
            return Tverticletext(
              image: category.imageUrl ?? '',
              title: category.name ?? 'No Name',
              onTap: () => Get.to(() => ProductDetailList(categoryId: category.id!)),);
          },
        );
      }),
    );
  }
}