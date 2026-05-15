import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/splash_screen/splash_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

class SplashScreen extends StatelessWidget {
   const SplashScreen({super.key});


  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());

    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 26,right: 26,),
        child: Center(child: Image.asset(AppAssets.MAIN_LOGO, fit: BoxFit.scaleDown,)),
      ),
    );
  }
}
