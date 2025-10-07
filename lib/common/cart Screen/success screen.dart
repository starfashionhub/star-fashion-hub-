import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/utils/constants/image_strings.dart';

import '../../navigation_menu.dart';
import '../../utils/constants/sizes.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.onPressed,
  });

  final String image, title, subtitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(Tsize.defaultSpace),
            child: Column(
                children: [
            Image(image: AssetImage(TImages.scrollItem1)),
        const SizedBox(height: Tsize.spaceBtwSections),

        Text("title", style: Theme
            .of(context)
            .textTheme
            .headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: Tsize.spaceBtwItems),

        Text("title", style: Theme
            .of(context)
            .textTheme
            .headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: Tsize.spaceBtwItems),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Get.to(() => NavigationMenu()),
            child: Text("Continue"),
          ),
        ),
      ],
    ),
        ),
    ),
    );
  }
}
