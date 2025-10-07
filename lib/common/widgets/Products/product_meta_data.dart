import 'package:flutter/material.dart';
import 'package:try001/common/text/t_brand_title_with_verified_icon.dart';
import 'package:try001/common/widgets/Products/product_title_text.dart';
import 'package:try001/common/widgets/product_cards/product_price_text.dart';
import 'package:try001/features/authentication/models/product_detail_model.dart';
import 'package:try001/features/authentication/models/product_model.dart';
import 'package:try001/utils/constants/enums.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../product_cards/rounded_container.dart';

class TProductMetadata extends StatelessWidget {
  final ProductDetailModel product;

  const TProductMetadata({super.key, required this.product});

  String _calculateDiscount(String original, String discounted) {
    final originalPrice = double.tryParse(original) ?? 0;
    final discountPrice = double.tryParse(discounted) ?? 0;
    if (originalPrice == 0 || discountPrice == 0) return '0';
    final discount = ((originalPrice - discountPrice) / originalPrice) * 100;
    return discount.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TRoundedContainer(
              radius: Tsize.sm,
              backgroundColor: Tcolors.secondary.withOpacity(0.8),
              padding: const EdgeInsets.symmetric(horizontal: Tsize.sm, vertical: Tsize.xs),
              child: Text(
                '${_calculateDiscount(product.price, product.discountPrice)}% OFF',
                style: Theme.of(context).textTheme.labelSmall!.apply(color: Tcolors.black),
              ),
            ),
            const SizedBox(width: Tsize.spaceBtwItems),

            /// Original Price with overflow handling
            Text(
              '₹${product.price}',
              style: Theme.of(context).textTheme.bodySmall!.apply(
                decoration: TextDecoration.lineThrough,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
            const SizedBox(width: Tsize.spaceBtwItems),

            /// Discounted Price with overflow handling
            Expanded(
              child: TProductPriceText(
                price: '₹${product.discountPrice}',
                isLarge: false,
                maxLines: 1, // Add this in the widget
              ),
            ),
          ],
        ),  const SizedBox(height: Tsize.spaceBtwItems /1.5),

        ///title
        TProductTitleText(title: product.name),
        const SizedBox(height: Tsize.spaceBtwItems /1.5),

        ///stock status
        Row(
          children: [
            const TProductTitleText(title: 'Status'),
            const SizedBox(width: Tsize.spaceBtwItems),
            Text(
              product.stock > 0 ? "In Stock" : "Out of Stock",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ), const SizedBox(height: Tsize.spaceBtwItems /1.5),

        ///brand
        TBrandTitlewithVerifiedICon(
          title: product.category.name,
          brandTextSize: TextSizes.medium,
        ),
      ],
    );
  }
}
