import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  //todo: data
  String appLanguage = 'en';

  //todo: function to change data
  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    }
    //todo: appLanguage => default language
    //todo: newLanguage => user select new language
    appLanguage = newLanguage;
    notifyListeners();
  }
}
