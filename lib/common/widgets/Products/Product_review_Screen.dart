import 'package:flutter/material.dart';
import 'package:try001/common/widgets/Products/product_overal_rating.dart';
import 'package:try001/common/widgets/Products/product_review_indicator.dart';
import 'package:try001/common/widgets/Products/rating_indicator.dart';
import 'package:try001/common/widgets/Products/user_review_card.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../appbarforhomescreen.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Sfhappbar(title: Text("Reviews & Ratings")),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Here is the rating and reviews given by the star fashion hub regular customers",
              ),
              const SizedBox(height: Tsize.spaceBtwItems),

              ///--overall product rating
              TOverallProductRating(),
              RatingIndicator(rating: 3.5),
              Text("12,611",style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: Tsize.spaceBtwSections),


              ///user review list
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),

            ],
          ),
        ),
      ),
    );
  }
}


