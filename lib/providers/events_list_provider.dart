import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../model/event.dart';
import '../utils/firebase_utils.dart';

class EventsListProvider extends ChangeNotifier {
  //todo: data
  List<Event> eventsList = [];
  List<Event> filterEventsList = [];
  List<String> eventsNameList = [];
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

  void getAllEvents() async {
    //todo: get all events
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection().get();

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

  void getFilterEvents() async {
    //todo: get all events
    var querySnapshot = await FirebaseUtils.getEventsCollection().get();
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

  void getFilterEventsFromFireStore() async {
    var querySnapshot = await FirebaseUtils.getEventsCollection()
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

  void changeSelectedIndex(int newSelectedIndex) {
    selectedIndex = newSelectedIndex;
    selectedIndex == 0 ? getAllEvents() : getFilterEventsFromFireStore();
  }
}
