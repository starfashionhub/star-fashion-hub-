import 'package:flutter/material.dart';
import 'package:try001/features/authentication/models/cart_model.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/image_strings.dart';
import '../../utils/constants/sizes.dart';
import '../text/t_brand_title_with_verified_icon.dart';
import '../widgets/Products/product_title_text.dart';
import '../widgets/images/t_round_image.dart';

class CartItem extends StatelessWidget {
  final CartData item;
  const CartItem({super.key, required this.item});


  @override
  Widget build(BuildContext context) {
    final Product = item.product;
    return Row(
      children: [
        TRoundedImage(
          imageUrl: Product.mainImage,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(Tsize.sm),
          backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? Tcolors.darkgrey
                  : Tcolors.grey,
        ),
        const SizedBox(width: Tsize.spaceBtwItems),

        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               TBrandTitlewithVerifiedICon(title: Product.name),
              Flexible(
                child:  TProductTitleText(
                  title: Product.slug,
                  maxLines: 1,
                ),
              ),

              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Color',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: Product.colorOptions.isNotEmpty
                          ? Product.colorOptions.first
                          : 'N/A',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: 'Size',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: Product.sizeOptions.isNotEmpty
                          ? Product.sizeOptions.first
                          : 'N/A',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
