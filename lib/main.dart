import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/change_language_controller.dart';
import 'package:snapmart/controllers/change_theme_controller.dart';
import 'package:snapmart/my_app.dart';


Future<void> main() async {
  final changeThemeController = Get.put(ChangeThemeController());
  final changeLanguageController = Get.put(ChangeLanguageController(),);
  //load Translations
  Map<String,Map<String,String>> translations ={};
  final enJson = await rootBundle.loadString('assets/languages/en.json');
  final esJson = await rootBundle.loadString('assets/languages/es.json');
  translations['en_US']=Map<String,String>.from(json.decode(enJson));
  translations['es_ES']=Map<String,String>.from(json.decode(esJson));
  runApp( SnapMart(changeThemeController:changeThemeController,changeLanguageController: changeLanguageController,
    translations: translations,
  ),);
}

