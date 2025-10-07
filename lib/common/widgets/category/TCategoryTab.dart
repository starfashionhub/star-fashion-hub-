import 'package:flutter/material.dart';
import 'package:try001/Profile/ProfileScreen.dart';
import 'package:try001/common/widgets/product_cards/grid_layout.dart';
import 'package:try001/common/widgets/product_cards/product_card_vertical.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../text/Section_heading.dart';
import '../images/brand_show_case.dart';

class Tcategorytab extends StatelessWidget {
  const Tcategorytab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              TBrandShowCase(
                images: [
                  TImages.scrollItem2,
                  TImages.scrollItem1,
                  TImages.Pakistanisuit,
                ],
              ),
              const SizedBox(height: Tsize.spaceBtwItems),

              ///products
              TsectionHeading(title: 'You might like', onPressed: () {}),
              const SizedBox(height: Tsize.spaceBtwItems),

              const TProductGridView(),
              const SizedBox(height: Tsize.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}
