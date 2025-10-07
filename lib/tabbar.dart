import 'package:flutter/material.dart';
import 'package:try001/utils/constants/colors.dart';


class TTabBar extends StatelessWidget implements PreferredSizeWidget{

  const TTabBar ({super.key,required this.tabs});

  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {

    return Material(
   color :Theme.of(context).brightness == Brightness.dark
       ? Tcolors.black
       : Tcolors.grey,
      child: TabBar(
        tabs: tabs,
          isScrollable: true,
          indicatorColor: Tcolors.primarycolor,
          labelColor: Theme.of(context).brightness == Brightness.dark
              ? Tcolors.white
              : Tcolors.primarycolor,
          ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

}


