

import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_navigation_screen/admin_navigation_screen.dart';
import 'package:online_book_shop_fyp/network_sevices/stripe_services.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';

import '../../auth_controller.dart';
import '../../main.dart';
import '../../utils/base_controller.dart';
import '../../utils/user_controller.dart';
import '../cart_screen/cart_screen_controller.dart';

class LoginScreenController extends GetxController{



  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final BaseController _baseController = BaseController(Get.context, (){});

  void login() async{

    var email = emailController.text.trim();
    var password = passwordController.text.trim();
    if (email.isEmpty) {
      showOkAlertDialog(
          context: Get.context!,
          title: 'ERROR',
          message: 'ENTER_EMAIL');
      return;
    }
    if (!GetUtils.isEmail(email)) {
      showOkAlertDialog(
          context: Get.context!,
          title: 'ERROR',
          message: 'INVALID_EMAIL');
      return;
    }
    if (password.isEmpty) {
      showOkAlertDialog(
          context: Get.context!,
          title: 'ERROR',
          message: 'PASSWORD_REQUIRED');
      return;
    }

    try {
      print('>>>>>>>>>>>>>>LOGIN START');
      //_baseController.showProgress();

      UserCredential credential =
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = credential.user!.uid;

      // 🔥 Fetch user role
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('user')
          .doc(uid)
          .get();
      print('User');
      String role = userDoc['role'];
      Get.find<AuthController>().setRole(role);
      _baseController.hideProgress();
      final userController = Get.put(UserController());
      final cartController = Get.put(CartScreenController());
      await userController.getUser();   // 🔥 fetch fresh user data
      await cartController.fetchUserCart();
      if (role == 'admin') {
        Get.offAll(() => AdminNavigationScreen());
      } else {
        Get.offAll(() => NavigationScreen());
      }
    } catch (e) {

      _baseController.hideProgress();
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: e.toString(),
      );
      debugPrint(e.toString());

    }





  }
}