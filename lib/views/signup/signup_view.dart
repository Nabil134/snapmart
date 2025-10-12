import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/controllers/signup_controller.dart';

import '../../utils/constant/colors.dart';
import '../../utils/constant/texts.dart';
import '../../utils/shape/custom_shape.dart';

class SignUpView extends StatelessWidget {
   SignUpView({super.key});
   SignUpController signUpController = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title:UText.signUpTitle.tr,
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 14,vertical: 14),
          child: Column(
            children: [
              Form(
                key: signUpController.formKey,
                child: Column(children: [
                //Name TextField
                TextFormField(
                  controller: signUpController.nameController,
                  validator: signUpController.validateName,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                  cursorColor:Colors.black,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person,color: Colors.grey,),
                    hintText: UText.signUpNameHintText.tr,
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
                //Name TextField
                const SizedBox(height: 20,),
                //LastName TextField
                TextFormField(
                  controller: signUpController.lastNameController,
                  validator: signUpController.validateLastName,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                  cursorColor:Colors.black,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person,color: Colors.grey,),
                    hintText: UText.signUpLastNameHintText.tr,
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
                //LastName TextField
                const SizedBox(height: 20,),
                Obx(
                  ()=> TextFormField(
                    obscureText: signUpController.isPassword.value,
                    controller: signUpController.passwordController,
                    validator: signUpController.validatePassword,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hoverColor: Colors.transparent,
                      prefixIcon: Icon(Icons.password,color: Colors.grey,),
                      suffixIcon: IconButton(onPressed: (){
                        signUpController.isPassword.toggle();
                      },icon:
                      Icon(signUpController.isPassword.value?Icons.visibility_off:Icons.visibility),),
                      hintText: UText.signUpPasswordHintText.tr,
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
                /*ConfirmPassword TextField*/
                Obx(
                  ()=> TextFormField(
                    obscureText: signUpController.isConfirmPassword.value,
                    validator: signUpController.validateConfirmPassword,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hoverColor: Colors.transparent,
                      prefixIcon: Icon(Icons.password,color: Colors.grey,),
                      suffixIcon: IconButton(onPressed: (){
                        signUpController.isConfirmPassword.toggle();
                      }, icon: Icon(signUpController.isConfirmPassword.value?
                      Icons.visibility_off:Icons.visibility),),
                      hintText: UText.signUpConfirmPasswordHintText.tr,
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
                /*ConfirmPassword textField*/
                const SizedBox(height: 20,),
                //SignUp Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: UColors.primaryColor,
                    ),
                    onPressed: (){
                    //  signUpController.signUp();
                      signUpController.register();
                    },child: Text(UText.signUpTitle.tr),),
                ),
                //SignUp Button
                const SizedBox(height: 20,),
                /*last portion start here*/
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(UText.alreadyHaveAnAccount.tr,style: Theme.of(context).textTheme.titleSmall!.apply(
                      color:UColors.primaryColor,
                    ),
                    ),
                    TextButton(onPressed: (){
                      signUpController.goToLogin();
                    }, child: Text(UText.loginTitle.tr,style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color:UColors.primaryColor,
                    ),),),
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

