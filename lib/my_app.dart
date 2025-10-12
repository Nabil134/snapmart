import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/routes/app_pages.dart';
import 'package:snapmart/utils/constant/texts.dart';
import 'package:snapmart/utils/theme/theme.dart';

import 'controllers/change_language_controller.dart';
import 'controllers/change_theme_controller.dart';


class SnapMart extends StatelessWidget {
  ChangeThemeController changeThemeController = Get.find<ChangeThemeController>();
  ChangeLanguageController changeLanguageController= Get.find<ChangeLanguageController>();
Map<String,Map<String,String>> translations;
   SnapMart({super.key,required this.changeThemeController,required this.changeLanguageController,required this.translations});


  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> GetMaterialApp(
        locale: changeLanguageController.currentLocale.value,
        translationsKeys: translations,
        initialRoute: AppPages.initial,
        fallbackLocale: Locale("en","US"),
        getPages: AppPages.routes,
        debugShowCheckedModeBanner: false,
        title: UText.appTitle,
        theme: UAppTheme.lightTheme,
        themeMode: changeThemeController.themeMode.value,
        darkTheme: UAppTheme.darkTheme,
      ),
    );
  }
}

