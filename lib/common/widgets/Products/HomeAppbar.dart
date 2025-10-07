import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/cart%20Screen/cart_screen.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/texts.dart';
import '../appbarforhomescreen.dart';
import 'cart_menu_icon.dart';

class HomeAppbarTheme extends StatelessWidget {
  const HomeAppbarTheme({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Sfhappbar(

      title: Column(
        children: [
          Text(
            TTexts.homeAppbarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Tcolors.grey),
          ),
          Text(
            TTexts.homeAppbarSubTitle,
            style: Theme.of(context).textTheme.bodyMedium!
                .apply(color: Tcolors.white),
          ),
        ],
      ),
      actions: [
        CartCounterItem(
          onPressed: () {
            Get.to(() => CartScreen());
          },
          iconcolor: Tcolors.white,
        ),
      ],
    );
  }
}
