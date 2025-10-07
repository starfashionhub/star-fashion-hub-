import 'package:flutter/material.dart';
import 'package:try001/common/text/t_brand_title_with_verified_icon.dart';
import 'package:try001/common/widgets/Products/product_title_text.dart';
import 'package:try001/common/widgets/product_cards/product_price_text.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/utils/constants/image_strings.dart';

import '../../../features/authentication/controllers/shadows.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../images/t_circuler_icon.dart';
import '../images/t_round_image.dart';

class TProductCardHorizontal extends StatelessWidget {
  const TProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Tsize.productImageRadius),
        color:
            Theme.of(context).brightness == Brightness.dark
                ? Tcolors.darkgrey
                : Tcolors.white,
      ),
      child: Row(
        children: [
          TRoundedContainer(
            height: 120,
            padding: const EdgeInsets.all(Tsize.sm),
            backgroundColor:
                Theme.of(context).brightness == Brightness.dark
                    ? Tcolors.dark
                    : Tcolors.light,
            child: Stack(
              children: [
                SizedBox(
                  height: 120,
                  width: 120,
                  child: TRoundedImage(
                    imageUrl: TImages.Pakistanisuit,
                    applyImageRadius: true,
                  ),
                ),
                Positioned(
                  top: 12,
                  child: TRoundedContainer(
                    radius: Tsize.sm,
                    backgroundColor: Tcolors.secondary.withOpacity(0.8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: Tsize.sm,
                      vertical: Tsize.xs,
                    ),
                    child: Text(
                      '25%',
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge!.apply(color: Tcolors.black),
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  right: 0,
                  child: TCirculerIcon(
                    icon: Icons.monitor_heart,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(top: Tsize.sm, left: Tsize.sm),
              child: Column(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TProductTitleText(
                        title: "Jade chevron suit",
                        smallSize: true,
                      ),
                      SizedBox(height: Tsize.spaceBtwItems / 2),
                      TBrandTitlewithVerifiedICon(title: "jade"),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(child: TProductPriceText(price: "550/-")),

                      Container(
                        decoration: BoxDecoration(
                          color: Tcolors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(Tsize.cardRadiusMd),
                            bottomRight: Radius.circular(
                                Tsize.productImageRadius),
                          ),
                        ),
                        child: const SizedBox(
                            width: Tsize.iconLg * 1.2,
                            height: Tsize.iconLg * 1.2,
                            child: Center(
                                child: Icon(Icons.add, color: Tcolors.white))
                        ),

                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
