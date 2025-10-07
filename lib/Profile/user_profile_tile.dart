import 'package:flutter/material.dart';

import '../common/widgets/images/t_circuler_image.dart';
import '../utils/constants/colors.dart';
import '../utils/constants/image_strings.dart';
import '../utils/constants/sizes.dart';

class TUserProfileTile extends StatelessWidget {
  const TUserProfileTile({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: TCirculerImage(
        image: TImages.onBoardingImage1,
        width: 50,
        height: 50,
        padding: 0,
      ),
      title: Text(
        "Star fashion hub",
        style: Theme.of(
          context,
        ).textTheme.headlineSmall!.apply(color: Tcolors.white),
      ),
      subtitle: Text(
        "starfashionhub2025@gmail.com",
        style: Theme.of(
          context,
        ).textTheme.bodyMedium!.apply(color: Tcolors.white),
      ),
      trailing: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.edit, color: Tcolors.white),
      ),
    );
  }
}
