import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/login_controller.dart';

import '../../utils/constant/colors.dart';
import '../../utils/constant/texts.dart';
import '../../utils/shape/custom_shape.dart';
import '../changeTheme/change_theme.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  LoginController loginController = Get.find<LoginController>();


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return CustomScaffold(
      title:UText.loginTitle.tr,
      child: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 14,vertical: 14),
          child: Column(
            children: [
              Form(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                key: loginController.formKey,
                child: Column(children: [
                const SizedBox(height: 20,),
                //Email TextField
                TextFormField(
                  controller: loginController.emailController,
                  validator: loginController.validateEmail,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                  cursorColor:Colors.black,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email,color: Colors.grey,),
                    hintText: UText.loginEmailHintText.tr,
                    hintStyle:Theme.of(context).textTheme.bodySmall,
                    hoverColor: Colors.transparent,
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                //Email TextField
                const SizedBox(height: 20,),
                /*Password TextField*/
                Obx(() =>
                TextFormField(
                  validator: loginController.validatePassword,
                  controller: loginController.passwordController,
                  obscureText: loginController.isPassword.value,
                  cursorColor: Colors.black,
                  decoration: InputDecoration(
                    hoverColor: Colors.transparent,
                    prefixIcon: Icon(Icons.password,color: Colors.grey,),
                    suffixIcon: IconButton(onPressed: (){
                      loginController.isPassword.toggle();
                    },icon: Icon(loginController.isPassword.value?Icons.visibility_off:Icons.visibility),),
                    hintText: UText.loginPasswordHintText.tr,
                    hintStyle: Theme.of(context).textTheme.bodySmall,
                    filled: true,
                    fillColor: Colors.grey.shade300,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Colors.grey.shade300,
                      ),
                    ),
                  ),
                ),
                ),
                /*Password textField*/
                const SizedBox(height: 20,),
                /*CheckBox ForgetPassword start here*/
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(
                    ()=> Checkbox(
                              activeColor: UColors.primaryColor,
                              value: loginController.rememberMe.value, onChanged: (value){
                                loginController.rememberMe.value=value??false;
                          }
                          ),
                        ),
                        Text(UText.rememberMe.tr,style: Theme.of(context).textTheme.titleSmall!.apply(
                          color:UColors.primaryColor,
                        ),
                        ),
                      ],
                    ),
                    TextButton(onPressed: (){}, child: Text(UText.forgetPassword.tr,style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color:UColors.primaryColor,
                    ),),),
                  ],),
                /*CheckBox ForgetPassword end here*/
                const SizedBox(height: 20,),
                //Login Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: UColors.primaryColor,
                    ),
                    onPressed: (){
                    //  loginController.login();
                      loginController.loginMethod();
                    },child: Text(UText.loginTitle.tr),),
                ),
                //Login Button
                const SizedBox(height: 20,),
                /*last portion start here*/
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(UText.dontHaveAnAccount.tr,style: Theme.of(context).textTheme.titleSmall!.apply(
                      color:UColors.primaryColor,
                    ),
                    ),
                    TextButton(onPressed: (){
                      loginController.goToSignUp();
                    }, child: Text(UText.signUpTitle.tr,style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color:UColors.primaryColor,
                    ),),),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: UColors.primaryColor,
                        ),
                        child: IconButton(
                          icon: Icon(
                            isDark ? Icons.dark_mode : Icons.light_mode,
                            size: 15,
                            color: isDark ? UColors.textBlack : UColors.textWhite,
                          ),
                          onPressed: () {
                           Get.toNamed('/changeTheme');
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: UColors.primaryColor,
                        ),
                        child: IconButton(
                          icon: Icon(
                            isDark ? Icons.language : Icons.language_outlined,
                            size: 15,
                            color: isDark ? UColors.textBlack : UColors.textWhite,
                          ),
                          onPressed: () {
                           Get.toNamed('/changeLanguage');
                          },
                        ),
                      ),
                    ),
                  ],),
                /*last portion end here*/
              ],),),
            ],
          ),
        ),
      ),
    );
  }
}

