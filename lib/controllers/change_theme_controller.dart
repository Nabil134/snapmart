import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constant/texts.dart';

class ChangeThemeController extends GetxController{
  Rx<ThemeMode> themeMode = ThemeMode.light.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadTheme();
  }
  /*changeTheme start here*/
void changeTheme(ThemeMode mode){
  themeMode.value=mode;
  Get.changeThemeMode(mode);
}
/*changeTheme end here*/
/*loadTheme start here*/
Future<void> loadTheme() async {
final prefs=  await SharedPreferences.getInstance();
final savedTheme = prefs.getString(UText.themeKey);
if(savedTheme== ThemeMode.dark.toString()){
themeMode.value=ThemeMode.dark;
Get.changeThemeMode(ThemeMode.dark);
}
else{
  themeMode.value = ThemeMode.light;
  Get.changeThemeMode(ThemeMode.light);
}
}
/*loadTheme end here*/
/*saveTheme start here*/
Future<void>saveTheme(ThemeMode mode) async {
  final prefs = await SharedPreferences.getInstance();
  themeMode.value=mode;
  prefs.setString(UText.themeKey,mode.toString(),);
}
/*saveTheme end here*/
/*ChangeTheme start here*/
void changeThemeMode(ThemeMode mode){
  Get.changeThemeMode(mode);
saveTheme(mode);
}
/*ChangeTheme end here*/
}