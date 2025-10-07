import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

class CartCounterItem extends StatelessWidget {
  const CartCounterItem({
    super.key,
    required this.onPressed,
    required this.iconcolor,
  });

  final Color iconcolor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(Icons.shopping_bag, color: iconcolor),
        ),
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: Tcolors.black,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              '2',
              style: Theme.of(context).textTheme.labelLarge!.apply(
                color: Tcolors.white,
                fontSizeFactor: 0.8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
