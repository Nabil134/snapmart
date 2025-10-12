import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/change_theme_controller.dart';
import 'package:snapmart/utils/shape/custom_shape.dart';

import '../../utils/constant/texts.dart';

class ChangeThemeScreen extends StatelessWidget {
   ChangeThemeScreen({super.key});
   ChangeThemeController changeThemeController = Get.find<ChangeThemeController>();

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: UText.changeTheme.tr,
      child: Column(children: [
Padding(
  padding: const EdgeInsets.all(20),
  child:   Container(

    padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),

    decoration: BoxDecoration(

      borderRadius: BorderRadius.circular(10),
color: Colors.grey.shade300,
      border: Border.all(

        color: Colors.black,

      ),

    ),

    child: Column(children: [

  Obx(

        ()=> RadioListTile<ThemeMode>(

activeColor: Colors.black,
      splashRadius: 0,
      overlayColor: MaterialStateProperty.all(Colors.transparent),


      title: Text(UText.lightTheme.tr,style: TextStyle(
        color: Colors.black,
      ),),



      value: ThemeMode.light, groupValue: changeThemeController.themeMode.value, onChanged: (value) {



      if(value!=null){



        changeThemeController.changeThemeMode(value);



      }



    },),

  ),

      Obx(

      ()=> RadioListTile<ThemeMode>(
        splashRadius: 0,
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        activeColor: Colors.black,
          title: Text(UText.darkTheme.tr,style: TextStyle(color: Colors.black),),

          value: ThemeMode.dark, groupValue: changeThemeController.themeMode.value, onChanged: (value) {

          if(value!=null){

            changeThemeController.changeThemeMode(value);

          }

        },),

      ),

    ],),

  ),
),
      ],),
    );
  }
}
