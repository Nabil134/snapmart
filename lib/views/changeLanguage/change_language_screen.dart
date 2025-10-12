import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/change_language_controller.dart';
import 'package:snapmart/utils/shape/custom_shape.dart';

import '../../utils/constant/texts.dart';

class ChangeLanguageScreen extends StatelessWidget {
   ChangeLanguageScreen({super.key});
   ChangeLanguageController changeLanguageController = Get.find<ChangeLanguageController>();

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: UText.changeLanguage.tr,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 14,vertical: 14),
        child: Column(children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.black,
              ),
            ),
            child: Obx(
                ()=> Column(children: [
                  //English
RadioListTile(
  splashRadius: 0,
    value: "en",
    title: Text(UText.englishLanguage.tr),
    groupValue: changeLanguageController.currentLocale.value.languageCode, onChanged: (value){
changeLanguageController.changeLanguage(value!);
}),
                  //English
                  //Spanish
                RadioListTile(
                  splashRadius: 0,
                    value: "es",
                    title: Text(UText.spanishLanguage.tr),
                    groupValue: changeLanguageController.currentLocale.value.languageCode, onChanged: (value){
changeLanguageController.changeLanguage(value!);
                    }),
                  //Spanish
              ],),
            ),
          ),
        ],),
      ),
    );
  }
}
