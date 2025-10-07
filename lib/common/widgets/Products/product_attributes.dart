import 'package:flutter/material.dart';
import 'package:try001/common/text/Section_heading.dart';
import 'package:try001/common/widgets/Products/choice_chip.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../../../utils/constants/colors.dart';

class ProductAttributes extends StatelessWidget {
  final List<String>? sizeOptions;
  final List<String>? colorOptions;

  const ProductAttributes({
    super.key,
    required this.sizeOptions,
    required this.colorOptions,
  });


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (colorOptions != null && colorOptions!.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TsectionHeading(title: "Colors", showActionButton: false),
              const SizedBox(height: Tsize.spaceBtwItems / 2),
              Wrap(
                spacing: 8,
                children: colorOptions!.map(
                      (color) => TChoiceChip(
                    text: color,
                    selected: false, // ✅ selection logic later
                    onSelected: (value) {},
                  ),
                ).toList(),
              ),
            ],
          ),
        if (sizeOptions != null && sizeOptions!.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TsectionHeading(title: "Size", showActionButton: false),
              const SizedBox(height: Tsize.spaceBtwItems / 2),
              Wrap(
                spacing: 8,
                children: sizeOptions!.map(
                      (size) => TChoiceChip(
                    text: size,
                    selected: false,
                    onSelected: (value) {},
                  ),
                ).toList(),
              ),
            ],
          ),
      ],
    );
  }
}
