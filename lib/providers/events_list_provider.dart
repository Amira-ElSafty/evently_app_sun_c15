import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../model/event.dart';
import '../utils/firebase_utils.dart';

class EventsListProvider extends ChangeNotifier {
  //todo: data
  List<Event> eventsList = [];
  List<Event> filterEventsList = [];
  List<String> eventsNameList = [];
  List<Event> favoriteEventList = [];
  int selectedIndex = 0;

  List<String> getEventsNameList(BuildContext context) {
    return eventsNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
  }

  void getAllEvents(String uId) async {
    //todo: get all events
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection(uId).get();

    /// List<Event>  'List<QueryDocumentSnapshot<Event>>
    eventsList = querySnapshot.docs.map(
      (doc) {
        return doc.data();
      },
    ).toList();
    filterEventsList = eventsList; //todo : all events
    //todo: sorting
    filterEventsList.sort(
      (event1, event2) {
        return event1.eventDateTime.compareTo(event2.eventDateTime);
      },
    );
    notifyListeners();
  }

  void getFilterEvents(String uId) async {
    //todo: get all events
    var querySnapshot = await FirebaseUtils.getEventsCollection(uId).get();
    eventsList = querySnapshot.docs.map(
      (doc) {
        return doc.data();
      },
    ).toList();
    // todo:  filter events
    filterEventsList = eventsList.where(
      (event) {
        // if(event.eventName == eventsNameList[selectedIndex]){
        //   return true ;
        // }else{
        //   return false ;
        // }
        return event.eventName == eventsNameList[selectedIndex];
      },
    ).toList();
    //todo: sorting events
    filterEventsList.sort(
      (event1, event2) {
        return event1.eventDateTime.compareTo(event2.eventDateTime);
      },
    );
    notifyListeners();
  }

  void getFilterEventsFromFireStore(String uId) async {
    var querySnapshot = await FirebaseUtils.getEventsCollection(uId)
        .orderBy('event_date_time')
        .where('event_name', isEqualTo: eventsNameList[selectedIndex])
        .get();
    filterEventsList = querySnapshot.docs.map(
      (doc) {
        return doc.data();
      },
    ).toList();
    notifyListeners();
  }

  void updateIsFavorite(Event event, String uId) {
    //todo: update is favorite
    FirebaseUtils.getEventsCollection(uId)
        .doc(event.id)
        .update({'is_favorite': !event.isFavorite})
        //todo: online
        .then(
      (value) {
        ToastUtils.toastMsg(
            msg: 'Event updated Successfully.',
            backgroundColor: AppColors.greenColor,
            textColor: AppColors.whiteColor);
        //todo: get all events , filter events
        selectedIndex == 0 ? getAllEvents(uId) : getFilterEvents(uId);
        //todo: get all favorite events
        getAllFavoriteEvents(uId);
      },
    )
        //todo: offline
        .timeout(Duration(milliseconds: 500), onTimeout: () {
      ToastUtils.toastMsg(
          msg: 'Event updated Successfully.',
          backgroundColor: AppColors.greenColor,
          textColor: AppColors.whiteColor);
      //todo: get all events , filter events
      selectedIndex == 0 ? getAllEvents(uId) : getFilterEvents(uId);
      //todo: get all favorite events
      getAllFavoriteEvents(uId);
    });

    notifyListeners();
  }

  void getAllFavoriteEvents(String uId) async {
    //todo: get all events
    var querySnapshot = await FirebaseUtils.getEventsCollection(uId).get();
    eventsList = querySnapshot.docs.map(
      (doc) {
        return doc.data();
      },
    ).toList();
    //todo: filter events => is favorite
    favoriteEventList = eventsList.where((event) {
      return event.isFavorite == true;
    }).toList();
    notifyListeners();
  }

  void getAllFavoriteEventsFromFireStore(String uId) async {
    var querySnapshot = await FirebaseUtils.getEventsCollection(uId)
        .orderBy('event_date_time')
        .where('is_favorite', isEqualTo: true)
        .get();
    favoriteEventList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    notifyListeners();
  }

  void changeSelectedIndex(int newSelectedIndex, String uId) {
    selectedIndex = newSelectedIndex;
    selectedIndex == 0 ? getAllEvents(uId) : getFilterEventsFromFireStore(uId);
  }
}
