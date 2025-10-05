import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/routes/app_pages.dart';
import 'package:snapmart/utils/constant/texts.dart';
import 'package:snapmart/utils/theme/theme.dart';

import 'controllers/change_theme_controller.dart';


class SnapMart extends StatelessWidget {
  ChangeThemeController changeThemeController = Get.find<ChangeThemeController>();
   SnapMart({super.key,required this.changeThemeController});


  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> GetMaterialApp(
        initialRoute: AppPages.initial,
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

