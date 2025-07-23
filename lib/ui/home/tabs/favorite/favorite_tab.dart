import 'package:evently_sun_c15/providers/events_list_provider.dart';
import 'package:evently_sun_c15/providers/user_provider.dart';
import 'package:evently_sun_c15/ui/home/tabs/home_tab/widget/event_item.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_text_field.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class FavoriteTab extends StatefulWidget {
  FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  TextEditingController searchController = TextEditingController();
  late EventsListProvider eventListProvider;
  late UserProvider userProvider;

  @override
  void initState() {
    // TODO: implement initState
    //todo: can execute before build
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //todo: can execute after build
      // eventListProvider.getAllFavoriteEvents();
      eventListProvider
          .getAllFavoriteEventsFromFireStore(userProvider.currentUser!.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    eventListProvider = Provider.of<EventsListProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
    return SafeArea(
        child: Column(
      children: [
        SizedBox(
          height: height * 0.02,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: CustomTextFormField(
            colorBorderSide: AppColors.primaryLight,
            cursorColor: AppColors.primaryLight,
            hintText: AppLocalizations.of(context)!.search_event,
            hintStyle: AppStyles.bold14Primary,
            prefixIcon: Image.asset(AppAssets.iconSearch),
            controller: searchController,
          ),
        ),
        Expanded(
          child: eventListProvider.favoriteEventList.isEmpty
              ? Center(
                  child: Text(
                  AppLocalizations.of(context)!.no_favorite_events_found,
                  style: AppStyles.medium16Black,
                ))
              : ListView.separated(
                  padding: EdgeInsets.only(top: height * 0.02),
              itemBuilder: (context, index) {
                    return EventItem(
                        event: eventListProvider.favoriteEventList[index]);
                  },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: height * 0.02,
                );
              },
                  itemCount: eventListProvider.favoriteEventList.length),
        )
      ],
    ));
  }
}
