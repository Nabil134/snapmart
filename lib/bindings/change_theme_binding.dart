import 'package:get/get.dart';
import 'package:snapmart/controllers/change_theme_controller.dart';


class ChangeThemeBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ChangeThemeController(),);
  }
}