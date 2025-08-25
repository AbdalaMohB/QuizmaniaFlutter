import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocalizationService extends GetxController {
  Locale currentLanguage = Locale('en');

  void toggleLanguage() {
    if (currentLanguage.languageCode == 'en') {
      currentLanguage = const Locale('ar');
    } else {
      currentLanguage = const Locale('en');
    }
    Get.updateLocale(currentLanguage);
  }
}
