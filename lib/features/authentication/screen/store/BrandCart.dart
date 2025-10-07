import 'package:flutter/material.dart';

import '../../../../common/text/t_brand_title_with_verified_icon.dart';
import '../../../../common/widgets/images/t_circuler_image.dart';
import '../../../../common/widgets/product_cards/rounded_container.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';


class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,
    required bool showBorder,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: TRoundedContainer(
        padding: const EdgeInsets.all(Tsize.sm),
        showBorder: true,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [

            ///-- icon
            Flexible(
              child: TCirculerImage(
                isNetworkImage: false,
                image: TImages.google,
                backgroundColor: Colors.transparent,
                overlayColor: Theme
                    .of(context)
                    .brightness == Brightness.dark
                    ? Tcolors.white
                    : Tcolors.black,
              ),
            ),
            const SizedBox(
                width: Tsize.spaceBtwItems / 2),


            ///text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment
                    .start,
                children: [
                  const TBrandTitlewithVerifiedICon(
                      title: "jade",
                      brandTextSize: TextSizes.large),
                  Text(
                    "20 products",
                    overflow: TextOverflow.ellipsis,
                    style: Theme
                        .of(context)
                        .textTheme
                        .labelMedium,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
