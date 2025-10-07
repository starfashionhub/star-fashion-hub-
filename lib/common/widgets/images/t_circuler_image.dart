import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TCirculerImage extends StatelessWidget {
  const TCirculerImage({
    super.key,
    this.fit,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.backgroundColor,
    this.width = 56,
    this.height =56,
    this.padding =Tsize.sm,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double width, height, padding;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      padding: const EdgeInsets.all(Tsize.sm),
      decoration: BoxDecoration(
        color:
        Theme
            .of(context)
            .brightness == Brightness.dark
            ? Tcolors.black
            : Tcolors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Image(
        fit: fit,
        image:isNetworkImage ? NetworkImage(image) : AssetImage(image) as ImageProvider,
        color:overlayColor,
      ),
    );
  }
}
