import 'package:flutter/material.dart';
import 'package:try001/common/widgets/Products/Search_Container.dart';
import 'package:try001/common/widgets/Products/cart_menu_icon.dart';
import 'package:try001/common/widgets/appbarforhomescreen.dart';
import 'package:try001/common/widgets/product_cards/grid_layout.dart';
import 'package:try001/features/authentication/screen/store/BrandCart.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../../../../common/text/Section_heading.dart';
import '../../../../common/widgets/category/TCategoryTab.dart';
import '../../../../tabbar.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: Sfhappbar(
          title: Text(
            "Store",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            CartCounterItem(onPressed: () {}, iconcolor: Tcolors.white),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor:
                    Theme.of(context).brightness == Brightness.dark
                        ? Tcolors.black
                        : Tcolors.white,
                expandedHeight: 440,

                flexibleSpace: Padding(
                  padding: EdgeInsets.all(Tsize.defaultSpace),
                  child: ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      ///-search bar
                      const SizedBox(height: Tsize.spaceBtwItems),
                      const TSearchContainer(
                        text: "Search in Store",
                        showBorder: true,
                        showBackground: false,
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(height: Tsize.spaceBtwSections),

                      ///- brands
                      TsectionHeading(
                        title: 'Featured Brands',
                        onPressed: () {},
                      ),
                      const SizedBox(height: Tsize.spaceBtwItems / 1.5),

                      const TProductGridView()    ],
                  ),
                ),

                ///Tabs -- Tutorial
                bottom: const TTabBar(
                  tabs: [
                    Tab(child: Text("Pakistani Suit")),
                    Tab(child: Text("Pathani fabric")),
                    Tab(child: Text("Cotton suit material")),
                    Tab(child: Text("Stitched Material")),
                  ],
                ),
              ),
            ];
          },
          body: const TabBarView(
            children: [
              Tcategorytab(),
              Tcategorytab(),
              Tcategorytab(),
              Tcategorytab(),
            ],
          ),
        ),
      ),
    );
  }
}
