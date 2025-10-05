import 'package:get/get.dart';
import 'package:snapmart/bindings/login_bindings.dart';
import 'package:snapmart/bindings/signup_bindings.dart';
import 'package:snapmart/routes/app_routes.dart';
import 'package:snapmart/views/changeTheme/change_theme.dart';
import 'package:snapmart/views/login/login_view.dart';
import 'package:snapmart/views/signup/signup_view.dart';

import '../bindings/change_theme_binding.dart';

class AppPages{
  static const initial ='/';
  static final routes=[
    GetPage(name: AppRoutes.login, page:()=>LoginView(),
      binding:LoginBinding(),
    ),
    GetPage(name:AppRoutes.signUp, page: ()=>SignUpView(),
        binding:SignUpBinding(), ),
    GetPage(name: AppRoutes.changeTheme, page: ()=>ChangeThemeScreen(),
      binding: ChangeThemeBinding(),
    ),
  ];
}