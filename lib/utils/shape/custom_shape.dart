import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/colors.dart';
import '../constant/images/images.dart';
import '../constant/texts.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
    this.child,
    this.title="",
    this.image,

  });
  final Widget? child;
  final String title;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                UColors.primaryColor,
                UColors.secondaryColor,
              ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

/*Section1*/
                Image.asset(UImage.logoImage,height: 150,width: 150,),
                Text(title,style: Theme.of(context).textTheme.titleMedium),
                /*Section1*/

              ],),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Get.height*0.65,
              width:  double.infinity,
              decoration: BoxDecoration(color:Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
