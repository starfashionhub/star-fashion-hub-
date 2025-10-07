import 'package:flutter/material.dart';

import '../../utils/constants/sizes.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Sub Total",style: Theme.of(context).textTheme.bodyMedium),
            Text("Rs. 550/-",style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: Tsize.spaceBtwItems /2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Shipping Fee",style: Theme.of(context).textTheme.bodyMedium),
            Text("Rs. 80/-",style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        const SizedBox(height: Tsize.spaceBtwItems /2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Order Total",style: Theme.of(context).textTheme.bodyMedium),
            Text("Rs. 630/-",style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: Tsize.spaceBtwItems /2),


      ],
    );
  }
}
