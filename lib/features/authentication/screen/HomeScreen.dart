import 'package:flutter/material.dart';
import 'package:try001/common/widgets/product_cards/grid_layout.dart';
import 'package:try001/features/authentication/controllers/categorycontroller.dart';
import 'package:try001/features/authentication/controllers/home_controller.dart';
import 'package:try001/features/authentication/controllers/productscreencontroller.dart';
import 'package:try001/features/authentication/screen/promo_slider.dart';
import '../../../common/text/Section_heading.dart';
import '../../../common/widgets/PrimaryHeaderContainer.dart';
import '../../../common/widgets/Products/HomeAppbar.dart';
import '../../../common/widgets/Products/Search_Container.dart';
import '../../../common/widgets/product_cards/product_card_vertical.dart';
import '../../../utils/constants/sizes.dart';
import 'package:get/get.dart';
import 'Homecategories.dart';

class Homescreen extends StatelessWidget {
   Homescreen({super.key});
   // final bannerController = Get.put(HomeController());
   // final categoryController = Get.put(CategoryController());
   // final productController = Get.put(ProductController());
   final homeController = Get.put(HomeController()); // ✅ Registers the instance
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  // this is used for customise name
                  const HomeAppbarTheme(),
                  //for spacing
                  const SizedBox(height: Tsize.spaceBtwSections),
                  // for search Container
                  TSearchContainer(text: 'Search in Store'),
                  const SizedBox(height: Tsize.spaceBtwSections),
                  // for categories
                  Padding(
                    padding: const EdgeInsets.only(left: Tsize.defaultSpace),
                    child: Column(
                      children: [
                        //heading of popular categories
                        TsectionHeading(
                          title: 'Populer Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: Tsize.spaceBtwItems),

                        //Categories
                        Categories_by_name(),
                      ],
                    ),
                  ),
                  SizedBox(height: Tsize.spaceBtwSections),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Tsize.defaultSpace),
              child: Column(
                children: [
              const  TPromoSlider(),
                 const  SizedBox(height: Tsize.spaceBtwSections),
                  const TProductGridView()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


