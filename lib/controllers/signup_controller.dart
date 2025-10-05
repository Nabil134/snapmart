import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snapmart/routes/app_routes.dart';
import 'package:snapmart/services/auth_service.dart';
import 'package:snapmart/utils/shared_pref_helper.dart';

class SignUpController extends GetxController{
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  RxBool isPassword=  false.obs;
  RxBool isConfirmPassword = false.obs;
  final authService = AuthService();

  /*Name Validation*/
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Name is required";
    }
    if (value.trim().length < 3) {
      return "Name must be at least 3 characters";
    }
    return null;
  }
  /*Name Validation*/
  /*Last Name Validation*/
  String? validateLastName(String? value) {   // ✅ Added
    if (value == null || value.trim().isEmpty) {
      return "Last name is required";
    }
    if (value.trim().length < 2) {
      return "Last name must be at least 2 characters";
    }
    return null;
  }
  /*Last Name Validation*/
  /*Email Validation*/
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!GetUtils.isEmail(value.trim())) {
      return "Enter a valid email";
    }
    return null;
  }
  /*Email Validation*/
  /*Password Validation*/
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  /*Password Validation*/
  /*ConfirmPassword Validation*/
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm Password is required";
    }
    if (value != passwordController.text) {
      return "Passwords do not match";
    }
    return null;
  }
  /*ConfirmPassword Validation*/
  /*signUp start here*/
  signUp(){
    if(formKey.currentState!.validate()){
      Get.snackbar(
        "Success",
        "Account Created for ${emailController.text}",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    else{
      Get.snackbar("Sign Up Failed", "Please Fill the Form",snackPosition: SnackPosition.TOP);
    }
  }
  /*signUp end here*/
/*goToSignUp start here*/
  goToLogin(){
    Get.toNamed(AppRoutes.login);
  }
/*goToSignUp end here*/
  /*register start here*/
 Future<void> register () async {
    if(formKey.currentState!.validate()){
try{
  Get.dialog(const Center(child: CircularProgressIndicator()),
      barrierDismissible: false);
  final userData={
    'first_name': nameController.text.trim(),
    'last_name': lastNameController.text.trim(),
    'password': passwordController.text.trim(),

  };
  final response= await authService.signUp(userData);
  if(response.containsKey("token")){
    await SharedPrefHelper.saveToken(response['token']);
    await SharedPrefHelper.saveUser(response.toString());
    Get.snackbar("Success", 'Account Created Successfully');
  }
  else{
    Get.snackbar("Error", 'Sign Up Failed. Try Again');
  }
  Get.back();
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
      Get.snackbar('Error', e.toString(),snackPosition: SnackPosition.BOTTOM);
    }
    }
  }
  /*register end her*/
@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}