import 'package:flutter/material.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/sizes.dart';

class SingleAddress extends StatelessWidget {
  const SingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
        width: double.infinity,
        showBorder: true,
        padding: const EdgeInsets.all(Tsize.md),
        backgroundColor: selectedAddress
            ? Tcolors.primarycolor.withOpacity(0.5)
            : Colors.transparent,
            borderColor :selectedAddress ? Colors.transparent
            : Theme.of(context).brightness == Brightness.dark
        ? Tcolors.darkgrey
        : Tcolors.grey,
      margin: EdgeInsets.only(bottom: Tsize.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(selectedAddress ? Icons.check :null,
            color: selectedAddress ?  Theme.of(context).brightness == Brightness.dark
                ? Tcolors.light
                : Tcolors.dark
                : null,


            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("82356 Timmy Coves,South Liana,Maine,87665,USA",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: Tsize.sm /2),
              const Text("+91 6359646511",maxLines: 1,overflow: TextOverflow.ellipsis),
              const SizedBox(height: Tsize.sm/2),
              const Text("371, bhoiwada ni pole,kalupur tower,kalupur",softWrap: true),
            ],
          )
        ],
      ),
    );
  }
}
