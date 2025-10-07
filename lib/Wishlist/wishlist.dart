import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/Wishlist/WishlistGridView.dart';
import 'package:try001/common/widgets/images/t_circuler_icon.dart';
import 'package:try001/common/widgets/appbarforhomescreen.dart';
import 'package:try001/features/authentication/controllers/wishlist_controller.dart';
import 'package:try001/features/authentication/screen/HomeScreen.dart';
import 'package:try001/utils/constants/sizes.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController wishlistController = Get.put(WishlistController());

    return Scaffold(
      appBar: Sfhappbar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          TCirculerIcon(
            icon: Icons.add,
            onPressed: () => Get.to(Homescreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: const [
              WishlistGridView(), // ✅ Updated widget below
            ],
          ),
        ),
      ),
    );
  }
}