import 'package:evently_sun_c15/providers/app_theme_provider.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../../../utils/app_colors.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.04, vertical: height * 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              //todo: change theme to dark
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.isDarkMode()
                ? getSelectedThemeItem(
                    languageText: AppLocalizations.of(context)!.dark)
                : getUnSelectedThemeItem(
                    languageText: AppLocalizations.of(context)!.dark),
          ),
          SizedBox(
            height: height * 0.02,
          ),
          InkWell(
            onTap: () {
              //todo: change theme to light
              themeProvider.changeTheme(ThemeMode.light);
            },
            child: themeProvider.isDarkMode()
                ? getUnSelectedThemeItem(
                    languageText: AppLocalizations.of(context)!.light)
                : getSelectedThemeItem(
                    languageText: AppLocalizations.of(context)!.light),
          ),
        ],
      ),
    );
  }

  Widget getSelectedThemeItem({required String languageText}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          languageText,
          style: AppStyles.bold20Primary,
        ),
        const Icon(
          Icons.check,
          color: AppColors.primaryLight,
          size: 35,
        )
      ],
    );
  }

  Widget getUnSelectedThemeItem({required String languageText}) {
    return Text(
      languageText,
      style: AppStyles.bold20Black,
    );
  }
}
