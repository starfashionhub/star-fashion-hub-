import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:try001/common/orders/order_screen.dart';
import 'package:try001/common/text/Section_heading.dart';
import 'package:try001/common/widgets/Products/product_add_to%20_cart.dart';
import 'package:try001/common/widgets/Products/product_attributes.dart';
import 'package:try001/common/widgets/Products/product_detail_image_slider.dart';
import 'package:try001/common/widgets/Products/product_meta_data.dart';
import 'package:try001/common/widgets/Products/rating_share_widget.dart';
import 'package:try001/features/authentication/controllers/productdetailcontroller.dart';
import 'package:try001/utils/constants/sizes.dart';
import '../../cart Screen/check_out_screen.dart';
import 'Product_review_Screen.dart';

class ProductDetail extends StatelessWidget {
  final int productId;

  ProductDetail({super.key, required this.productId});
  final ProductDetailController controller = Get.put(ProductDetailController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchProductDetail(productId);
    });

    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.product.value == null) {
        return const Scaffold(
          body: Center(child: Text("Product not found")),
        );
      }

      final product = controller.product.value!;

      return Scaffold(
        bottomNavigationBar: TBottomAddtoCart(product: product),
        body: SingleChildScrollView(
          child: Column(
            children: [
              /// Product Image Slider
              TProductImageSlider(
                images: product.productImages.map((img) => img.imageUrl).toList(),
                id: productId, // 👈 Pass the product ID here
              ),/// Product Details
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsize.defaultSpace,
                  vertical: Tsize.defaultSpace,
                ),
                child: Column(
                  children: [
                    /// Ratings & Share
                    TRatingAndShare(),

                    /// Metadata
                    TProductMetadata(product: product),

                    /// Attributes
                    ProductAttributes(
                      sizeOptions: product.sizeOptions,
                      colorOptions: product.colorOptions,
                    ),
                    const SizedBox(height: Tsize.spaceBtwSections),

                    /// Checkout Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Get.to(() =>  CheckoutScreen()),
                        child: const Text("Checkout"),
                      ),
                    ),

                    const SizedBox(height: Tsize.spaceBtwItems),

                    /// Description Section
                    const TsectionHeading(
                      title: "Description",
                      showActionButton: false,
                    ),
                    const SizedBox(height: Tsize.spaceBtwItems),
                    ReadMoreText(
                      product.description,
                      trimLines: 2,
                      trimMode: TrimMode.Line,
                      trimCollapsedText: "Show more",
                      trimExpandedText: "Less",
                      moreStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                      lessStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    /// Review Section
                    const Divider(),
                    const SizedBox(height: Tsize.spaceBtwItems),
                    TsectionHeading(
                      title: "Reviews (199)",
                      buttonTitle: "View All",
                      onPressed: () {
                        Get.to(() => const ProductReviewScreen()); // ✅ Yaha navigation hoga
                      },
                    ),
                    const SizedBox(height: Tsize.spaceBtwSections),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}