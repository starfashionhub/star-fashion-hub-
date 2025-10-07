import 'package:flutter/material.dart';
import 'package:try001/common/widgets/custome_shape.dart';
import 'package:try001/utils/helpers/helper_function.dart';

import '../../../utils/constants/colors.dart';

class TChoiceChip extends StatelessWidget {
  const TChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
          label: THelperFunctions.getColor(text) != null
              ? const SizedBox()
              : const Text(''),
          selected: selected,
          onSelected: onSelected,
          labelStyle: TextStyle(color: selected ? Tcolors.white : null),
          avatar: THelperFunctions.getColor(text) != null ? TCirculerContainer(
              width: 50,
              height: 50,
              backgroundColor: THelperFunctions.getColor(text)!) : null,
          shape:THelperFunctions.getColor(text) != null ? const CircleBorder() :null,
          labelPadding: THelperFunctions.getColor(text) != null ? const EdgeInsets
              .all(0) : null,
          padding: THelperFunctions.getColor(text) != null ? const EdgeInsets.all(
              0) : null,
          selectedColor: Colors.green,
          backgroundColor: THelperFunctions.getColor(text) != null
          ? THelperFunctions.getColor(text)!
          : null,
      ),
    );
  }
}
