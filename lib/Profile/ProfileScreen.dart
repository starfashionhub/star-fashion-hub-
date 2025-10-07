import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/Profile/profile.dart';
import 'package:try001/Profile/settings_menu_tile.dart';
import 'package:try001/Profile/user_profile_tile.dart';
import 'package:try001/common/Address/add_new_address.dart';
import 'package:try001/common/widgets/PrimaryHeaderContainer.dart';
import 'package:try001/common/widgets/appbarforhomescreen.dart';
import 'package:try001/common/widgets/images/t_circuler_image.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../common/text/Section_heading.dart';
import '../utils/constants/image_strings.dart';

class Profilescreen extends StatelessWidget {
  const Profilescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///-- header
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  Sfhappbar(
                    title: Text(
                      "Account",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: Tcolors.white),
                    ),
                  ),

                  ///--user profile
                  TUserProfileTile(onPressed: () => Get.to(()=> const Profile())),
                  const SizedBox(height: Tsize.spaceBtwSections),
                ],
              ),
            ),

            ///-- body
            Padding(
                padding:const EdgeInsets.all(Tsize.defaultSpace),
              child: Column(
                children: [
                ///-Account Settings
                  const TsectionHeading(title :"Account Settings",showActionButton: false),
                  const SizedBox(height: Tsize.spaceBtwItems),

                  TSettingsMenuTile(icon :Icons.home,title: "My address",subtitle: 'set shopping delivery address',onTap:() => Get.to(() => UserNewAddress())),
                  TSettingsMenuTile(icon :Icons.shopping_cart,title: "My Cart",subtitle: 'Add, remove products and move to checkout',onTap:(){}),
                  TSettingsMenuTile(icon :Icons.shopping_bag,title: "My Orders",subtitle: 'In progress and Completed orders',onTap: (){},),
                  TSettingsMenuTile(icon :Icons.comment_bank,title: "Bank Account",subtitle: 'Withdraw balance to registered bank account',onTap:(){}),
                  TSettingsMenuTile(icon :Icons.notifications,title: "Notifications",subtitle: 'set any kind of notification message',onTap:(){}),
                  TSettingsMenuTile(icon :Icons.security,title: "Account Privacy",subtitle: 'Manage data Usage and connected accounts',onTap:(){}),

                 /* ///-- App Settings
                  SizedBox(height: Tsize.spaceBtwSections),
                  TsectionHeading(title: "App Settings",showActionButton: false),
                  SizedBox(height: Tsize.spaceBtwItems),
                  TSettingsMenuTile(icon: Icons.upload, title: "Load data", subtitle: "Upload data to your cloud data base"),
                  */
                  ]

              ),
            ),
          ],
        ),
      ),
    );
  }
}