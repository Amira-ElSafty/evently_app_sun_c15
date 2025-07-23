import 'package:evently_sun_c15/providers/app_language_provider.dart';
import 'package:evently_sun_c15/providers/app_theme_provider.dart';
import 'package:evently_sun_c15/providers/events_list_provider.dart';
import 'package:evently_sun_c15/providers/user_provider.dart';
import 'package:evently_sun_c15/ui/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:evently_sun_c15/ui/home/tabs/profile/theme/theme_bottom_sheet.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_elevated_button.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_routes.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    var eventListProvider = Provider.of<EventsListProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryLight,
        toolbarHeight: height * 0.18,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50))),
        title: Padding(
          padding: EdgeInsets.only(bottom: height * 0.02),
          child: Row(
            children: [
              Image.asset(AppAssets.routeImage),
              SizedBox(
                width: width * 0.04,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userProvider.currentUser!.name,
                    style: AppStyles.bold24White,
                  ),
                  Text(
                    userProvider.currentUser!.email,
                    style: AppStyles.medium16White,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context)!.language,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight, width: 2)),
              child: InkWell(
                onTap: () {
                  showLanguageBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      languageProvider.appLanguage == 'en'
                          ? AppLocalizations.of(context)!.english
                          : AppLocalizations.of(context)!.arabic,
                      style: AppStyles.bold20Primary,
                    ),
                    const Icon(
                      Icons.arrow_drop_down_outlined,
                      size: 40,
                      color: AppColors.primaryLight,
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Text(
              AppLocalizations.of(context)!.theme,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight, width: 2)),
              child: InkWell(
                onTap: () {
                  showThemeBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      themeProvider.isDarkMode()
                          ? AppLocalizations.of(context)!.dark
                          : AppLocalizations.of(context)!.light,
                      style: AppStyles.bold20Primary,
                    ),
                    const Icon(
                      Icons.arrow_drop_down_outlined,
                      size: 40,
                      color: AppColors.primaryLight,
                    )
                  ],
                ),
              ),
            ),
            const Spacer(),
            CustomElevatedButton(
              onPressed: () {
                //todo: logout
                //todo: navigate to login screen
                // eventListProvider.favoriteEventList = [];
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.loginRouteName,
                  (route) => false,
                );
              },
              backgroundColor: AppColors.redColor,
              hasIcon: true,
              iconWidget: Padding(
                padding: EdgeInsets.only(left: width * 0.04),
                child: const Icon(
                  Icons.logout,
                  size: 35,
                  color: AppColors.whiteBgColor,
                ),
              ),
              text: AppLocalizations.of(context)!.logout,
              textStyle: AppStyles.regular20White,
            )
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => const LanguageBottomSheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => const ThemeBottomSheet(),
    );
  }
}
