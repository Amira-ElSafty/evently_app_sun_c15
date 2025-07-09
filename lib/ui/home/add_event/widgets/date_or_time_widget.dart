import 'package:evently_sun_c15/providers/app_theme_provider.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DateOrTimeWidget extends StatelessWidget {
  String iconDateOrTime;

  String eventDateOrTime;

  String chooseDateOrTime;

  VoidCallback onChooseDateOrTimeClick;

  DateOrTimeWidget(
      {required this.iconDateOrTime,
      required this.eventDateOrTime,
      required this.chooseDateOrTime,
      required this.onChooseDateOrTimeClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Row(
      children: [
        Image.asset(
          iconDateOrTime,
          color: themeProvider.isDarkMode()
              ? AppColors.whiteColor
              : AppColors.blackColor,
        ),
        SizedBox(
          width: width * 0.04,
        ),
        Text(
          eventDateOrTime,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Spacer(),
        TextButton(
            onPressed: () {
              onChooseDateOrTimeClick();
            },
            child: Text(
              chooseDateOrTime,
              style: AppStyles.medium16Primary,
            ))
      ],
    );
  }
}
