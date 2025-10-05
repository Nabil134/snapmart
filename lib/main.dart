import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/change_theme_controller.dart';
import 'package:snapmart/my_app.dart';


void main() {
  final changeThemeController = Get.put(ChangeThemeController());
  runApp( SnapMart(changeThemeController:changeThemeController,));
}

