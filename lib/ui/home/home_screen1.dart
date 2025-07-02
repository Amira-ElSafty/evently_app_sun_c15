import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int selectedIndex = 0;

  final List<IconData> unselectedIcons = [
    Icons.home_outlined,
    Icons.map_outlined,
    Icons.favorite_border,
    Icons.person_add_alt_1_outlined
  ];

  final List<IconData> selectedIcons = [
    Icons.home,
    Icons.map,
    Icons.favorite,
    Icons.person_add
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //todo: navigate to create event screen
        },
        child: const Icon(
          Icons.add,
          color: AppColors.whiteColor,
          size: 35,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        activeColor: AppColors.whiteColor,
        inactiveColor: AppColors.whiteBgColor,
        icons: List.generate(
          selectedIcons.length,
          (index) => index == selectedIndex
              ? selectedIcons[index]
              : unselectedIcons[index],
        ),
        activeIndex: selectedIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.sharpEdge,
        onTap: (index) => setState(() => selectedIndex = index),
        //other params
      ),
    );
  }
}
