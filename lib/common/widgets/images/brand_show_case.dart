import 'package:flutter/material.dart';

import '../../../features/authentication/screen/store/BrandCart.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../product_cards/rounded_container.dart';

class TBrandShowCase extends StatelessWidget{
  const TBrandShowCase({
    super.key,
    required this.images,
});

  final List<String> images;
  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      showBorder: true,
      borderColor: Tcolors.darkgrey,
      backgroundColor: Colors.transparent,
      padding:const EdgeInsets.all(Tsize.md),
      margin: const EdgeInsets.only(bottom: Tsize.spaceBtwItems),
      child: Column(
        children: [
          /// brand with Products Count
          const TBrandCard(showBorder: false),


          /// Brand top 3 images
          Row(
            children:
            images.map((image) => brandTopProductImageWidget(image, context)).toList(),
          )


        ],
      ),
    );
  }
  Widget brandTopProductImageWidget(String image,context){
    return Expanded(child: TRoundedContainer(
      height: 100,
      padding: const EdgeInsets.all(Tsize.md),
      margin: const EdgeInsets.only(right: Tsize.sm),
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Tcolors.darkgrey
          : Tcolors.light,
      child: Image(fit: BoxFit.contain,image: AssetImage(image)),
    ));
  }

}