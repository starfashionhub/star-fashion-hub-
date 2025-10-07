import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/features/authentication/controllers/cartcontroller.dart';
import 'package:try001/features/authentication/models/product_detail_model.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TCirculerIcon extends StatelessWidget {
  const TCirculerIcon({
    super.key,
    this.width,
    this.height,
    this.size = Tsize.lg,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onPressed,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor != null
            ? backgroundColor!
            : Theme.of(context).brightness == Brightness.dark
            ? Tcolors.black.withOpacity(0.9)
            : Tcolors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
        onPressed: onPressed, // ✅ Use passed function
        icon: Icon(icon, color: color, size: size),
      ),
    );
  }
}

// Bottom Add to Cart Section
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
        color: Theme.of(context).brightness == Brightness.dark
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
          // Quantity Section
          Row(
            children: [
              TCirculerIcon(
                icon: CupertinoIcons.minus,
                backgroundColor: Tcolors.darkgrey,
                width: 40,
                height: 40,
                color: Tcolors.white,
                onPressed: () {
                  if (quantity > 1) {
                    setState(() {
                      quantity--;
                    });
                  }
                },
              ),
              const SizedBox(width: Tsize.spaceBtwItems),
              Text(quantity.toString(), style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: Tsize.spaceBtwItems),
              TCirculerIcon(
                icon: Icons.add,
                backgroundColor: Tcolors.black,
                width: 40,
                height: 40,
                color: Tcolors.white,
                onPressed: () {
                  setState(() {
                    quantity++;
                  });
                },
              ),
            ],
          ),
          // Add to Cart Button
          ElevatedButton(
            onPressed: () {
              cartController.addToCartAPI( productId: widget.product.id, // assuming 'id' is int
                quantity: quantity,
                );
              Future.delayed(const Duration(milliseconds: 500), () {
               // Get.toNamed('/cart');
              });
            },
            style: ElevatedButton.styleFrom(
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
