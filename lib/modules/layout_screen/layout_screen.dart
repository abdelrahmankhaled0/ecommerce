import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:ecommerce/modules/bottom_nav_bar_screens/favourit.dart';
import 'package:ecommerce/modules/bottom_nav_bar_screens/home.dart';
import 'package:ecommerce/modules/bottom_nav_bar_screens/setting.dart';
import 'package:ecommerce/modules/bottom_nav_bar_screens/shop.dart';
import 'package:flutter/material.dart';

class LayoutScreen extends StatefulWidget {
  LayoutScreen({super.key});

  static String routeName = '/layout';

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  List<IconData> icons = [
    Icons.home_filled,
    Icons.shopping_cart,
    Icons.favorite,
    Icons.person,
  ];

  List<Widget> screens = [
    HomeScreen(),
    ShopScreen(),
    FavouriteScreen(),
    SettingScreen(),
  ];

  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),

      body: screens[activeIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {},
        child: Icon(Icons.category_rounded, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        gapLocation: GapLocation.center,
        icons: icons,
        activeIndex: activeIndex,
        onTap: (index) {
          setState(() {
            activeIndex = index;
          });
        },
      ),
    );
  }
}
