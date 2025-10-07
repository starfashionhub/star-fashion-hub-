

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/features/authentication/controllers/home_controller.dart';
import 'package:try001/utils/constants/colors.dart';

import '../../../common/widgets/custome_shape.dart';
import '../../../common/widgets/images/t_round_image.dart';
import '../../../utils/constants/sizes.dart';

class TPromoSlider extends StatelessWidget {
  const TPromoSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>(); // ✅ Use the existing instance

    return Obx(() {
      // if (controller.isLoading.value) {
      //   return const Center(child: CircularProgressIndicator());
      // }

      if (controller.banners.isEmpty) {
        return const Center(child: Text("No banners available"));
      }

      return Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              viewportFraction: 1,
              onPageChanged: (index, _) =>
                  controller.updatePageIndicator(index),
            ),
            items: controller.banners
                .map((banner) => TRoundedImage(imageUrl: banner.imageUrl ?? ''))
                .toList(),
          ),
          const SizedBox(height: Tsize.spaceBtwItems),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(controller.banners.length, (i) {
                return TCirculerContainer(
                  width: 20,
                  height: 4,
                  margin: const EdgeInsets.only(right: 10),
                  backgroundColor: controller.carousalCurrentIndex.value == i
                      ? Tcolors.primarycolor
                      : Tcolors.grey,
                );
              }),
            ),
          ),
        ],
      );
    });
  }
}
