import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';
import '../widgets/images/t_circuler_icon.dart';

class TProductquantityAddandRemove extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const TProductquantityAddandRemove({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onDecrement,
          child: TCirculerIcon(
            icon: CupertinoIcons.minus,
            width: 32,
            height: 32,
            size: Tsize.md,
            color: theme.brightness == Brightness.dark
                ? Tcolors.white
                : Tcolors.black,
            backgroundColor: theme.brightness == Brightness.dark
                ? Tcolors.darkergrey
                : Tcolors.light,
          ),
        ),
        const SizedBox(width: Tsize.spaceBtwItems),
        Text('$quantity', style: theme.textTheme.titleSmall),
        const SizedBox(width: Tsize.spaceBtwItems),
        GestureDetector(
          onTap: onIncrement,
          child: const TCirculerIcon(
            icon: Icons.add,
            width: 32,
            height: 32,
            size: Tsize.md,
            backgroundColor: Tcolors.primarycolor,
          ),
        ),
      ],
    );
  }
}