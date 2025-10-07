import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/cart%20Screen/cart_screen.dart';
import 'package:try001/common/widgets/images/t_circuler_icon.dart';
import 'package:try001/features/authentication/controllers/cartcontroller.dart';
import 'package:try001/features/authentication/models/product_detail_model.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TBottomAddtoCart extends StatefulWidget {
  final ProductDetailModel product;

  const TBottomAddtoCart({super.key, required this.product});

  @override
  State<TBottomAddtoCart> createState() => _TBottomAddtoCartState();
}

class _TBottomAddtoCartState extends State<TBottomAddtoCart> {
  final CartController cartController = Get.find<CartController>();
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Tsize.defaultSpace,
        vertical: Tsize.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color:
            Theme.of(context).brightness == Brightness.dark
                ? Tcolors.darkgrey
                : Tcolors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(Tsize.cardRadiusLg),
          topRight: Radius.circular(Tsize.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Quantity controls
          Flexible(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (quantity > 0) {
                      setState(() {
                        quantity--;
                      });
                    }
                  },
                  child: TCirculerIcon(
                    icon: CupertinoIcons.minus,
                    backgroundColor: Tcolors.darkgrey,
                    width: 40,
                    height: 40,
                    color: Tcolors.white,
                  ),
                ),
                const SizedBox(width: Tsize.spaceBtwItems),
                Flexible(
                  child: Text(
                    quantity.toString(),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: Tsize.spaceBtwItems),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  child: const TCirculerIcon(
                    icon: Icons.add,
                    backgroundColor: Tcolors.black,
                    width: 40,
                    height: 40,
                    color: Tcolors.white,
                  ),
                ),
              ],
            ),
          ),

          // Add to Cart Button with logic
          ElevatedButton(
            onPressed: () async {
              final added = await cartController.addToCartAPI(
                productId: widget.product.id, // assuming 'id' is int
                quantity: quantity,
              );

              if (added) {
                print("✅ Item successfully added to cart");
                Get.snackbar(
                  "Cart",
                  "Item added successfully",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
                Get.to(() => const CartScreen());
              } else {
                print("❌ Item NOT added to cart");
                Get.snackbar(
                  "Error",
                  "Failed to add item",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            }, style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(Tsize.md),
              backgroundColor: Tcolors.black,
              side: const BorderSide(color: Tcolors.black),
            ),
            child: const Text("Add to Cart"),
          ),
        ],
      ),
    );
  }
}
