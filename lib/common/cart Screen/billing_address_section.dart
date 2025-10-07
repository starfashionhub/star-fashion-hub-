import 'package:flutter/material.dart';
import 'package:try001/common/text/Section_heading.dart';

import '../../utils/constants/sizes.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TsectionHeading(title: 'shipping Address',buttonTitle: 'change',onPressed: (){}),
        Text("star fashion hub",style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: Tsize.spaceBtwItems/2),

        Row(
          children: [
            const Icon(Icons.phone,color: Colors.grey,size: 16),
            const SizedBox(width: Tsize.spaceBtwItems),
            Text("+91 6359646511",style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: Tsize.spaceBtwItems/2),
        Row(
          children: [
            const Icon (Icons.location_history,color: Colors.grey,size: 16),
            const SizedBox(width: Tsize.spaceBtwItems),
            Expanded(child: Text("371,gali no-1,bhoiwada ni pole,ahmedabad-380001",style: Theme.of(context).textTheme.bodyMedium,softWrap: true,))
          ],
        )
      ],
    );
  }
}
