import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon = Icons.search,
    this.showBackground = true,
    this.showBorder =true,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: Tsize.defaultSpace), this.onChanged, this.onSubmitted,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: MediaQuery.of(Get.context!).size.width,
          padding: const EdgeInsets.all(Tsize.md),
          decoration: BoxDecoration(
            color:
            showBackground
                ? Theme.of(context).brightness == Brightness.dark
                ? Tcolors.dark
                : Tcolors.light
                : Colors.transparent,
            borderRadius: BorderRadius.circular(Tsize.cardRadiusLg),
            border: showBorder ? Border.all(color: Tcolors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(icon, color: Tcolors.grey),
              const SizedBox(width: Tsize.spaceBtwItems),
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search...",
                  ),
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
