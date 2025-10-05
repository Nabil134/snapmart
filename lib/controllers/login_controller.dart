import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapmart/routes/app_routes.dart';
import 'package:snapmart/utils/shared_pref_helper.dart';

import '../services/auth_service.dart';

class LoginController extends GetxController{
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool isPassword= true.obs;
  RxBool rememberMe = false.obs;
  final authService = AuthService();
  /*ValidateEmail*/
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    // Basic email regex
    if (!GetUtils.isEmail(value.trim())) {
      return "Enter a valid email";
    }
    return null;
  }
  /*ValidateEmail*/
  /*ValidatePassword*/
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }
  /*ValidatePassword*/
  /*login start here*/
  void login(){
    if(formKey.currentState!.validate()){
      Get.snackbar(
        "Login",
        "Login successful for ${emailController.text}",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    else{
Get.snackbar("Login Failed", "Please Enter Correct Email or Password",snackPosition: SnackPosition.TOP);
    }
  }
  /*login end here*/

/*goToSignUp start here*/
goToSignUp(){
Get.toNamed(AppRoutes.signUp);
}
/*goToSignUp end here*/
  /*loginMethod start here*/
  Future<void> loginMethod() async {
    if(formKey.currentState!.validate()){
try{
  Get.dialog(const Center(child: CircularProgressIndicator()),
      barrierDismissible: false);
  final credentials ={
    'email':emailController.text.trim(),
    'password':passwordController.text.trim(),
  };
  final response =await authService.login(credentials);
  Get.back();
  if(response.containsKey('token')){
await SharedPrefHelper.saveToken(response['token']);
Get.snackbar('Success', 'Login Successfull');
  }
  else{
    Get.snackbar('Error', 'Invalid Credential');
  }
}
on DioException catch(e){
  Get.back();
  String message="Something went wrong. Please try again.";
  if(e.type==DioExceptionType.connectionTimeout){
    message = "Connection Timeout. Please check your internet.";
  }
  else if(e.type==DioExceptionType.receiveTimeout){
    message = "Server took too long to respond.";
  }
  else if(e.type==DioExceptionType.unknown && e.error is SocketException){
    message = "No Internet Connect";
  }
  else if(e.type==DioExceptionType.badResponse){
    final statusCode=e.response?.statusCode;
    switch(statusCode){
      case 400:
        message = e.response?.data['message'] ?? "Invalid request data.";
        break;
      case 401:
        message = "Unauthorized. Please check your credentials.";
        break;
      case 403:
        message = "Access forbidden. You don’t have permission.";
        break;
      case 404:
        message = "Server not found. Please try again later.";
        break;
      case 409:
        message = "Email already exists. Try a different one.";
        break;
      case 422:
        message = "Validation failed. Check your input.";
        break;
      case 500:
        message = "Internal server error. Please try again later.";
        break;
      default:
        message = e.response?.data['message'] ??
            "Server returned status code $statusCode.";
    }
  }
  Get.snackbar("Error", message, snackPosition: SnackPosition.BOTTOM);
}

    catch(e){
      Get.back();
      Get.snackbar('Error', e.toString());
    }
    }
  }
  /*loginMethod end here*/
@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}