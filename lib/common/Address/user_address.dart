import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/Address/add_new_address.dart';
import 'package:try001/common/Address/single-address.dart';
import 'package:try001/common/widgets/appbarforhomescreen.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/utils/constants/colors.dart';

import '../../utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => Get.to(() => const UserNewAddress()),
      child: const Icon(Icons.add,color: Tcolors.black),
        backgroundColor: Tcolors.white,
      ),
      appBar: Sfhappbar(
        showBackArrow: true,
        title: Text("Address",style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              SingleAddress(selectedAddress: true),
          SingleAddress(selectedAddress: false),
            ],
          ),
        ),
      ),

    );
  }
}
