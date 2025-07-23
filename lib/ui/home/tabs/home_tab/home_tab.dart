import 'package:evently_sun_c15/providers/events_list_provider.dart';
import 'package:evently_sun_c15/providers/user_provider.dart';
import 'package:evently_sun_c15/ui/home/tabs/home_tab/widget/event_item.dart';
import 'package:evently_sun_c15/ui/home/tabs/home_tab/widget/event_tab_item.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var eventListProvider = Provider.of<EventsListProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    eventListProvider.getEventsNameList(context);
    if (eventListProvider.eventsList.isEmpty) {
      eventListProvider.getAllEvents(userProvider.currentUser!.id);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.welcome_back,
                  style: AppStyles.regular14White,
                ),
                Text(
                  userProvider.currentUser!.name,
                  style: AppStyles.bold24White,
                ),
              ],
            ),
            const Spacer(),
            const ImageIcon(
              AssetImage(AppAssets.iconTheme),
              color: AppColors.whiteColor,
            ),
            Container(
              margin: EdgeInsets.only(left: width * 0.02),
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.whiteColor),
              child: Text(
                'EN',
                style: AppStyles.bold14Primary,
              ),
            ),
          ],
        ),
        bottom: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          toolbarHeight: height * 0.1,
          title: Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.iconMap),
                  SizedBox(
                    width: width * 0.02,
                  ),
                  Text(
                    'Cairo , Egypt',
                    style: AppStyles.medium14White,
                  )
                ],
              ),
              SizedBox(
                height: height * 0.01,
              ),
              DefaultTabController(
                  length: eventListProvider.eventsNameList.length,
                  child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.zero,
                    indicatorColor: AppColors.transparentColor,
                    dividerColor: AppColors.transparentColor,
                    tabs: eventListProvider.eventsNameList.map(
                      (eventName) {
                        return EventTabItem(
                            selectedTextStyle:
                                Theme.of(context).textTheme.headlineMedium!,
                            unSelectedTextStyle:
                                Theme.of(context).textTheme.headlineSmall!,
                            selectedBgColor: Theme.of(context).focusColor,
                            isSelected: eventListProvider.selectedIndex ==
                                eventListProvider.eventsNameList
                                    .indexOf(eventName),
                            eventName: eventName);
                      },
                    ).toList(),
                    onTap: (index) {
                      eventListProvider.changeSelectedIndex(
                          index, userProvider.currentUser!.id);
                    },
                  ))
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
              child: eventListProvider.filterEventsList.isEmpty
                  ? Center(
                      child: Text(
                        AppLocalizations.of(context)!.no_events_found,
                        style: AppStyles.bold16Black,
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.only(top: height * 0.02),
                  itemBuilder: (context, index) {
                        return EventItem(
                          event: eventListProvider.filterEventsList[index],
                        );
                      },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: height * 0.02,
                    );
                  },
                      itemCount: eventListProvider.filterEventsList.length))
        ],
      ),
    );
  }
}
