import 'package:evently_sun_c15/ui/home/tabs/favorite/favorite_tab.dart';
import 'package:evently_sun_c15/ui/home/tabs/home_tab/home_tab.dart';
import 'package:evently_sun_c15/ui/home/tabs/map/map_tab.dart';
import 'package:evently_sun_c15/ui/home/tabs/profile/profile_tab.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> tabs = [HomeTab(), MapTab(), FavoriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        height: height * 0.08,
        color: Theme.of(context).primaryColor,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: BottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            items: [
              builtBottomNavigationBarItem(
                  index: 0,
                  selectedIconName: AppAssets.iconHomeSelected,
                  unSelectedIconName: AppAssets.iconHome,
                  label: AppLocalizations.of(context)!.home),
              builtBottomNavigationBarItem(
                  index: 1,
                  selectedIconName: AppAssets.iconMapSelected,
                  unSelectedIconName: AppAssets.iconMap,
                  label: AppLocalizations.of(context)!.map),
              builtBottomNavigationBarItem(
                  index: 2,
                  selectedIconName: AppAssets.iconFavoriteSelected,
                  unSelectedIconName: AppAssets.iconFavorite,
                  label: AppLocalizations.of(context)!.favorite),
              builtBottomNavigationBarItem(
                  index: 3,
                  selectedIconName: AppAssets.iconProfileSelected,
                  unSelectedIconName: AppAssets.iconProfile,
                  label: AppLocalizations.of(context)!.profile),
            ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //todo: navigate to create event screen
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        child: const Icon(
          Icons.add,
          color: AppColors.whiteColor,
          size: 35,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectedIndex],
    );
  }

  BottomNavigationBarItem builtBottomNavigationBarItem(
      {required String selectedIconName,
      required String unSelectedIconName,
      required String label,
      required int index}) {
    return BottomNavigationBarItem(
        icon: ImageIcon(AssetImage(
            selectedIndex == index ? selectedIconName : unSelectedIconName)),
        label: label);
  }
}
