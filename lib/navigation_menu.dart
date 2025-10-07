import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/Profile/ProfileScreen.dart';
import 'package:try001/Wishlist/wishlist.dart';
import 'package:try001/features/authentication/screen/HomeScreen.dart';
import 'package:try001/features/authentication/screen/store/Store.dart';
import 'package:try001/utils/constants/colors.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    return Scaffold(
      bottomNavigationBar: Obx(
        () =>
            NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected:
              (index) => controller.selectedIndex.value = index,
          backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? Tcolors.black
                  : Colors.white,
          indicatorColor:
              Theme.of(context).brightness == Brightness.dark
                  ? Tcolors.white.withOpacity(0.1)
                  : Tcolors.black.withOpacity(0.1),
          destinations: <Widget>[
            NavigationDestination(
              selectedIcon: Icon(Icons.home),
              label: "Home",
              icon: Icon(Icons.home),
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.store),
              label: "Store",
              icon: Icon(Icons.store),
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.favorite),
              label: "wishlist",
              icon: Icon(Icons.favorite),
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.person),
              label: "Profile",
              icon: Icon(Icons.person),
            ),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final screens = [
     Homescreen(),
    const StoreScreen(),
    const WishlistScreen(),
    const Profilescreen(),
  ];
}
