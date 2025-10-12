

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/local_storage.dart';

class ChangeLanguageController extends GetxController{
var currentLocale = Locale('en','US').obs;
@override
  Future<void> onInit() async {
    super.onInit();
    String? langCode = await LocalStorage.getLanguage();
    if(langCode != null){
      changeLanguage(langCode);
    }
  }
  /*changeLanguage start here*/
void changeLanguage(String langCode){
  Locale locale = (langCode=='es')?Locale('es','ES'):Locale('en','US');
  Get.updateLocale(locale);
  currentLocale.value = locale;
  LocalStorage.saveLanguage(langCode);
}
/*changeLanguage end here*/
}