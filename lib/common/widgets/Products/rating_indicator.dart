import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../utils/constants/colors.dart';

class RatingIndicator extends StatelessWidget {
  const RatingIndicator({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rating,
      itemSize: 20,
      unratedColor: Tcolors.grey,
      itemBuilder:
          (_, __) => const Icon(Icons.star, color: Tcolors.primarycolor),
    );
  }
}
