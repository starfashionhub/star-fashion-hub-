import "package:flutter/material.dart";
import "package:try001/common/text/Section_heading.dart";
import "package:try001/common/widgets/appbarforhomescreen.dart";
import "package:try001/common/widgets/images/t_round_image.dart";
import "package:try001/common/widgets/product_cards/product_card_horizontal.dart";
import "package:try001/common/widgets/product_cards/rounded_container.dart";
import "package:try001/utils/constants/sizes.dart";

import "../../../utils/constants/image_strings.dart";

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Sfhappbar(title: Text("Pakistani suit"), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              const TRoundedImage(
                width: double.infinity,
                imageUrl: TImages.Pakistanisuit,
                applyImageRadius: true,
              ),
              const SizedBox(height: Tsize.spaceBtwSections),

              Column(
                children: [
                  TsectionHeading(title: "Unstiched suits", onPressed: () {}),
                  const SizedBox(height: Tsize.spaceBtwItems / 2),

                  SizedBox(
                    height: 120,
                    width: 120,
                    child: ListView.separated(
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder:
                          (context, index) =>
                              const SizedBox(width: Tsize.spaceBtwItems),
                      itemBuilder:
                          (context, index) => const TProductCardHorizontal(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
