import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/splash_screen/splash_screen.dart';

import '../../utils/user_controller.dart' show UserController;
import '../cart_screen/cart_screen_controller.dart';
import '../login_screen/login_screen.dart';

class NavigationScreenController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldkey = GlobalKey<ScaffoldState>();
  Rx<int> selectedIndex = Rx(0);



    void logout() {
      Get.defaultDialog(
        title: "Logout",
        middleText: "Are you sure you want to logout?",
        radius: 12,
        barrierDismissible: false,
        textCancel: "No",
        textConfirm: "Yes",
        confirmTextColor: Colors.white,

        onCancel: () {
          Get.back();
        },

        onConfirm: () async {
          // Close dialog
          Get.back();

          // Logout
          await FirebaseAuth.instance.signOut();
          Get.delete<UserController>();
          Get.delete<CartScreenController>();
          // Navigate to Login Screen
          Get.offAll(() =>  LoginScreen());
        },
      );
    }




}