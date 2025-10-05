import 'package:get/get.dart';
import 'package:snapmart/controllers/signup_controller.dart';

class SignUpBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SignUpController(),);
  }
}