import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/cart%20Screen/cart_screen.dart';
import 'package:try001/common/cart%20Screen/payment_mode_section.dart';
import 'package:try001/common/widgets/Products/Product_detail.dart';
import 'package:try001/features/authentication/controllers/payment_controller.dart';
import 'package:try001/features/authentication/controllers/wishlist_controller.dart';
import 'package:try001/features/authentication/screen/HomeScreen.dart';
import 'package:try001/features/authentication/screen/Homecategories.dart';
import 'package:try001/features/authentication/screen/Login.dart';
import 'package:try001/features/authentication/screen/onboarding.dart';
import 'package:try001/utils/theme/theme.dart';

import 'Profile/profile.dart';
import 'common/widgets/product_cards/product_card_horizontal.dart';
import 'features/authentication/controllers/cartcontroller.dart';
import 'features/authentication/controllers/order_controller.dart'; // ✅ Import added
import 'features/authentication/screen/Creat_account.dart';
import 'features/authentication/screen/store/Store.dart';
import 'navigation_menu.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: Sfhtheme.lightTheme,
      darkTheme: Sfhtheme.darkTheme,

      initialBinding: BindingsBuilder(() {
        Get.put(CartController());       // ✅ CartController registered
        Get.put(OrderController());
        Get.put(WishlistController());
        Get.put(PaymentController());
      }),

      home: Login(),
    );
  }
}