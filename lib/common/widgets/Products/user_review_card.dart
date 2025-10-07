import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:try001/common/widgets/Products/rating_indicator.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/image_strings.dart';

import '../../../utils/constants/sizes.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                    backgroundImage: AssetImage(TImages.onBoardingImage2)),
                const SizedBox(width: Tsize.spaceBtwItems),
                Text("Bhavesh", style: Theme
                    .of(context)
                    .textTheme
                    .titleLarge),
              ],
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),
        const SizedBox(width: Tsize.spaceBtwItems),

        ///Review
        Row(
          children: [
            const RatingIndicator(rating: 4),
            const SizedBox(width: Tsize.spaceBtwItems),
            Text("1-nov-2024", style: Theme
                .of(context)
                .textTheme
                .bodyMedium),
          ],
        ),
        const SizedBox(height: Tsize.spaceBtwItems),
        ReadMoreText(
          "Save time in Word with new buttons that show up where you need them. To change the way a picture fits in your document, click it and a button for layout options appears next to it. When you work on a ",
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText: "show Less",
          trimCollapsedText: "show more",
          moreStyle: TextStyle(fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Tcolors.primarycolor),
          lessStyle: TextStyle(fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Tcolors.primarycolor),
        ),
        const SizedBox(height: Tsize.spaceBtwItems),

        ///Company Review
        TRoundedContainer(
            backgroundColor: Theme
                .of(context)
                .brightness == Brightness.dark
                ? Tcolors.darkgrey
                : Tcolors.grey,
            child: Padding(padding: const EdgeInsets.all(Tsize.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "star fashion hub",
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: Tsize.spaceBtwItems),
                  Text(
                    "2-nov-2025",
                    style: Theme.of(context).textTheme.labelSmall,
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: Tsize.spaceBtwItems),
                  ReadMoreText(
                    "Save time in Word with new buttons that show up where you need them. To change the way a picture fits in your document, click it and a button for layout options appears next to it. When you work on a ",
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimExpandedText: "show Less",
                    trimCollapsedText: "show more",
                    moreStyle: TextStyle(fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Tcolors.primarycolor),
                    lessStyle: TextStyle(fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Tcolors.primarycolor),
                  ),
                ],
              ),
            ),
        ),
        const SizedBox(height: Tsize.spaceBtwItems),

      ],
    );
  }
}
