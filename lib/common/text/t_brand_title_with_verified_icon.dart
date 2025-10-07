import 'package:flutter/material.dart';
import 'package:try001/common/text/t_brand_title.dart';
import 'package:try001/utils/constants/enums.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';

class TBrandTitlewithVerifiedICon extends StatelessWidget {
  const TBrandTitlewithVerifiedICon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor = Tcolors.primarycolor,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
  });

  @override
  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: t_brand_title(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize,
          ),
        ),
        const SizedBox(width: Tsize.xs),
        const Icon(
          Icons.verified,
          color: Tcolors.primarycolor,
          size: Tsize.iconXs,
        ),
      ],
    );
  }
}
